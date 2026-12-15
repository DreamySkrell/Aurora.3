import { type DragEvent, type MouseEvent, useState } from 'react';
import { Icon } from 'tgui-core/components';
import type { BooleanLike } from 'tgui-core/react';
import { useBackend } from '../../backend';
import { focusMap } from '../../focus';

export type StorageItem = {
  ref: string;
  name: string;
  /** Key into the sprite table. */
  sprite: string | null;
  count: number;
  detail: string | null;
  container: BooleanLike;
};

export type StorageNode = {
  ref: string;
  name: string;
  slot: string | null;
  sprite: string | null;
  open: BooleanLike;
  pinned: BooleanLike;
  /** Shown in its own ItemStorage window; the tree draws only this row. */
  popped: BooleanLike;
  locked: BooleanLike;
  capacity: string;
  items: StorageItem[] | null;
  children: StorageNode[];
};

export type StorageTreeData = {
  pinned: StorageNode[];
  carried: StorageNode[];
  nearby: StorageNode[];
};

type Hovered = { name: string; hint: string };

type Dragged = { from: string; item: string };

type Context = {
  sprites: Record<string, string>;
  heldRef: string | null;
  heldName: string | null;
  hover: (entry: Hovered | null) => void;
  dragged: Dragged | null;
  setDragged: (entry: Dragged | null) => void;
  dropTarget: string;
  setDropTarget: (ref: string) => void;
};

/** Every container ref drawn in the tree, for filtering duplicate shortcuts. */
export function storageTreeRefs(tree: StorageTreeData | undefined) {
  const refs = new Set<string>();
  const walk = (node: StorageNode) => {
    refs.add(node.ref);
    node.children.forEach(walk);
  };
  if (tree) {
    [...tree.pinned, ...tree.carried, ...tree.nearby].forEach(walk);
  }
  return refs;
}

/** Pinned hotkeys: Shift+N in hotkey mode, Ctrl+Shift+N in either mode. */
const maxHotkeys = 9;

function itemHint(item: StorageItem, ctx: Context, hotkey?: number) {
  if (hotkey) return `Key: Shift+${hotkey} (hotkey mode) or Ctrl+Shift+${hotkey}`;
  if (item.container) return 'Click: open in place · Drag: move';
  if (ctx.heldRef) return `Click: use ${ctx.heldName || 'held item'} on it`;
  return 'Click: take · Shift-click: examine · Drag: move';
}

function Sprite({ sprite, ctx, fallback }: { sprite: string | null; ctx: Context; fallback: string }) {
  const src = sprite ? ctx.sprites[sprite] : null;
  return src ? <img src={src} alt="" draggable={false} /> : <Icon name={fallback} />;
}

function StorageCell({
  node,
  item,
  ctx,
  hotkey,
}: {
  node: StorageNode;
  item: StorageItem;
  ctx: Context;
  hotkey?: number;
}) {
  const { act } = useBackend();
  const label = item.count > 1 ? `${item.name} (${item.count})` : item.name;
  const hint = itemHint(item, ctx, hotkey);

  function click(event: MouseEvent<HTMLButtonElement>) {
    if (event.type === 'auxclick' && event.button !== 1) return;
    if (item.container && event.type === 'click' && !event.shiftKey && !event.altKey && !event.ctrlKey) {
      act('toggleStorage', { ref: item.ref });
      return;
    }
    act('storageItem', {
      ref: node.ref,
      item: item.ref,
      heldRef: ctx.heldRef,
      middle: event.button === 1,
      shift: event.shiftKey,
      ctrl: event.ctrlKey,
      alt: event.altKey,
    });
    if (event.detail) focusMap();
  }

  return (
    <li>
      <button
        type="button"
        className="HumanToolbar__storageCell"
        aria-label={label}
        aria-expanded={item.container ? !!node.children.find((child) => child.ref === item.ref) : undefined}
        draggable
        onClick={click}
        onAuxClick={click}
        onMouseEnter={() => ctx.hover({ name: label, hint })}
        onFocus={() => ctx.hover({ name: label, hint })}
        onMouseLeave={() => ctx.hover(null)}
        onDragStart={(event: DragEvent<HTMLButtonElement>) => {
          event.dataTransfer.effectAllowed = 'move';
          event.dataTransfer.setData('text/plain', item.ref);
          ctx.setDragged({ from: node.ref, item: item.ref });
        }}
        onDragEnd={() => {
          ctx.setDragged(null);
          ctx.setDropTarget('');
        }}
      >
        <Sprite sprite={item.sprite} ctx={ctx} fallback="cube" />
        {!!hotkey && <span className="HumanToolbar__storageHotkey">{hotkey}</span>}
        {(item.count > 1 || item.detail) && (
          <span className="HumanToolbar__storageCount">{item.count > 1 ? item.count : item.detail}</span>
        )}
        {!!item.container && <span className="HumanToolbar__storageNested" aria-hidden="true" />}
      </button>
    </li>
  );
}

function StorageBranch({
  node,
  depth,
  ctx,
  hotkeyBase,
}: {
  node: StorageNode;
  depth: number;
  ctx: Context;
  /** Number of pinned cells before this node; only set for pinned containers. */
  hotkeyBase?: number;
}) {
  const { act } = useBackend();
  const open = !!node.open;
  const canDrop = !!ctx.dragged && ctx.dragged.from !== node.ref && ctx.dragged.item !== node.ref;
  const dropProps = {
    'data-over': ctx.dropTarget === node.ref,
    onDragOver: (event: DragEvent<HTMLElement>) => {
      if (!canDrop) return;
      event.preventDefault();
      event.dataTransfer.dropEffect = 'move';
      ctx.setDropTarget(node.ref);
    },
    onDragLeave: () => {
      if (ctx.dropTarget === node.ref) ctx.setDropTarget('');
    },
    onDrop: (event: DragEvent<HTMLElement>) => {
      event.preventDefault();
      const dragged = ctx.dragged;
      ctx.setDragged(null);
      ctx.setDropTarget('');
      if (!dragged || !canDrop) return;
      act('moveStorageItem', { ref: dragged.from, item: dragged.item, target: node.ref });
    },
  };
  const title = node.slot ? `${node.name} · ${node.slot}` : node.name;

  return (
    <li className="HumanToolbar__storageBranch" style={{ '--storage-depth': depth } as Record<string, number>}>
      <div className="HumanToolbar__storageRow" {...dropProps}>
        <button
          type="button"
          className="HumanToolbar__storageToggle"
          aria-expanded={open}
          title={node.popped ? `${title} · in its own window` : `${title} · Ctrl-click or middle-click: pop out`}
          disabled={!!node.locked && !open && !node.popped}
          onClick={(event) => {
            // Ctrl-click pops a container out into its own window.
            act(event.ctrlKey && !node.popped ? 'popOutStorage' : 'toggleStorage', { ref: node.ref });
            if (event.detail) focusMap();
          }}
          onAuxClick={(event) => {
            if (event.button !== 1 || node.popped) return;
            event.preventDefault();
            act('popOutStorage', { ref: node.ref });
          }}
        >
          <span className="HumanToolbar__storageChevron" aria-hidden="true" />
          <span className="HumanToolbar__storageSprite">
            <Sprite sprite={node.sprite} ctx={ctx} fallback="box-open" />
          </span>
          <span className="HumanToolbar__storageLabel">
            <span className="HumanToolbar__storageText">{node.name}</span>
            {node.slot && <small>{node.slot}</small>}
          </span>
          {!!node.locked && <Icon name="lock" className="HumanToolbar__storageLock" />}
          {!!node.popped && <small className="HumanToolbar__storagePopped">Window</small>}
          <small className="HumanToolbar__storageCapacity">{node.capacity}</small>
        </button>
        {ctx.heldRef && ctx.heldRef !== node.ref && (
          <button
            type="button"
            className="HumanToolbar__storageAction"
            aria-label={`Put ${ctx.heldName || 'held item'} in ${node.name}`}
            title={`Put ${ctx.heldName || 'held item'} in ${node.name}`}
            onClick={(event) => {
              act('storeInStorage', { ref: node.ref, heldRef: ctx.heldRef });
              if (event.detail) focusMap();
            }}
          >
            <Icon name="arrow-right-to-bracket" rotation={90} />
          </button>
        )}
        <button
          type="button"
          className="HumanToolbar__storageAction"
          aria-pressed={!!node.popped}
          aria-label={node.popped ? `Put ${node.name} back in the sidebar` : `Open ${node.name} in its own window`}
          title={node.popped ? 'Pop in: back into the sidebar' : 'Pop out: open in its own window'}
          onClick={() => act(node.popped ? 'popInStorage' : 'popOutStorage', { ref: node.ref })}
        >
          <Icon name={node.popped ? 'down-left-and-up-right-to-center' : 'up-right-from-square'} />
        </button>
        <button
          type="button"
          className="HumanToolbar__storageAction"
          aria-pressed={!!node.pinned}
          aria-label={node.pinned ? `Unpin ${node.name}` : `Pin ${node.name}`}
          title={node.pinned ? 'Unpin' : 'Pin: keep it open at the top'}
          onClick={() => act('pinStorage', { ref: node.ref })}
        >
          <Icon name="thumbtack" />
        </button>
      </div>
      {open && (
        <ul className="HumanToolbar__storageGrid" {...dropProps}>
          {(node.items || []).map((item, index) => {
            const hotkey = hotkeyBase !== undefined ? hotkeyBase + index + 1 : undefined;
            return (
              <StorageCell
                key={item.ref}
                node={node}
                item={item}
                ctx={ctx}
                hotkey={hotkey && hotkey <= maxHotkeys ? hotkey : undefined}
              />
            );
          })}
          {!node.items?.length && <li className="HumanToolbar__storageEmpty">Empty</li>}
        </ul>
      )}
      {!!node.children.length && (
        <ul className="HumanToolbar__storageChildren">
          {node.children.map((child) => (
            <StorageBranch key={child.ref} node={child} depth={depth + 1} ctx={ctx} />
          ))}
        </ul>
      )}
    </li>
  );
}

function StorageGroup({
  title,
  nodes,
  ctx,
  hotkeys,
}: {
  title: string;
  nodes: StorageNode[];
  ctx: Context;
  hotkeys?: boolean;
}) {
  if (!nodes.length) return null;
  // Number cells across the pinned containers in order, as the server's draw-pinned verb does.
  let base = 0;
  return (
    <div className="HumanToolbar__storageGroup">
      <h3 className="HumanToolbar__storageGroupTitle">{title}</h3>
      <ul className="HumanToolbar__storageTree">
        {nodes.map((node) => {
          const hotkeyBase = hotkeys ? base : undefined;
          base += node.items?.length || 0;
          return (
            <StorageBranch key={node.ref} node={node} depth={0} ctx={ctx} hotkeyBase={hotkeyBase} />
          );
        })}
      </ul>
    </div>
  );
}

export function StorageTree(props: {
  tree: StorageTreeData;
  sprites: Record<string, string>;
  heldRef: string | null;
  heldName: string | null;
}) {
  const { tree, sprites, heldRef, heldName } = props;
  const [hovered, setHovered] = useState<Hovered | null>(null);
  const [dragged, setDragged] = useState<Dragged | null>(null);
  const [dropTarget, setDropTarget] = useState('');
  const ctx: Context = {
    sprites,
    heldRef,
    heldName,
    hover: setHovered,
    dragged,
    setDragged,
    dropTarget,
    setDropTarget,
  };

  return (
    <>
      <div className="HumanToolbar__storageScroll">
        <StorageGroup title="Pinned" nodes={tree.pinned} ctx={ctx} hotkeys />
        <StorageGroup title="Carried" nodes={tree.carried} ctx={ctx} />
        <StorageGroup title="Nearby" nodes={tree.nearby} ctx={ctx} />
      </div>
      <div className="HumanToolbar__storageInfo" aria-live="polite">
        <strong>{hovered?.name || 'Hover an item'}</strong>
        <small>{hovered?.hint || 'Click a container to open it here'}</small>
      </div>
    </>
  );
}

---
name: writing-for-humans
description: Use when explaining technical topics or writing, revising, or reviewing documentation, code comments, and PR descriptions for human readers. Make technical content easy to understand with concise visuals, concrete examples, and clear prose.
metadata:
  credits:
    skill: show-me
    author: Dex Horthy
    organisation: Humanlayer
    url: "https://github.com/humanlayer/skills/blob/main/plugins/show-me/skills/show-me/SKILL.md"
---

# Writing for humans

Make technical content easy to understand. **Prefer the smallest visual that explains the key point**, with brief supporting prose beside it. Skip preambles; use prose to explain reasons, constraints, and trade-offs.

Use **ASD-STE100 Simplified Technical English** as the writing reference. For Chinese, adapt its clarity principles to natural Chinese.

Use concise examples grounded in the actual system or situation when explaining **dense conceptual material, workflows spanning several stages, or complex designs**.

## Choose a view

Keep only the calls, files, props, states, and boundaries needed to answer the reader's question or compare the options under discussion. Use one view or combine a few when needed; choose the forms that help without overwhelming the reader.

- Show logic or an algorithm as **pseudocode**:

```text
on(save)
  if content is unchanged
    return cached result
  write new content
  return fresh result
```

- Show runtime control flow as a **call tree**:

```text
submitForm
  createSession
    persistPrompt
    launchAgent
  navigateToSession
```

- Show UI structure as a **component tree**, including state and module boundaries that matter:

```tsx
<SessionPage> (apps/example/src/routes/session.tsx)
  useSessionEvents()
  <SessionToolbar>
    <RunSkillButton> (packages/ui)
```

- Show file responsibility or a broad refactor as a **shallow file tree**:

```text
src/
├── commands/       # parses user actions
├── sessions/       # owns session state
└── transport/      # sends API requests
```

- Show component interaction, control flow, or data flow with **Mermaid**:

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Daemon
    User->>UI: choose command
    UI->>Daemon: send expanded prompt
    Daemon-->>UI: stream result
```

## Show a change

**Use `diff` when the point is what changes and the surrounding shape already exists.** Match the diff shape to the topic.

For a component change:

```diff
 <SessionPage>
   useSessionEvents()
   <SessionToolbar>
+    <RunSkillButton />
   <SessionTimeline>
+    <SkillResultCard />
```

For a file-layout change:

```diff
 src/
 ├── commands/
+│   └── show-me.ts       # expands the slash command
 ├── sessions/
-└── transport.ts
+└── transport/
+    ├── client.ts
+    └── stream.ts
```

For a call-tree or call-stack change:

```diff
 submitForm
   createSession
     persistPrompt
+    expandSkillMention
     launchAgent
-  navigateToSession
+  navigateToSession
+    subscribeToEvents
```

For a state or control-flow change:

```diff
 on(save)
-  write content
+  if content is unchanged
+    return cached result
+  write new content
+  invalidate cache
```

## Show a complete example

Show the whole block when **most of it is new**, when **omitted context would hide ownership or order**, or when the user needs a **copyable target shape**:

```ts
function expandSkill(command: string): string {
  const skillName = command.slice(1)
  return `use the ${skillName} skill`
}
```

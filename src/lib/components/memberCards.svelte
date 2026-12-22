<script lang="ts">
  import * as Card from "./ui/card/index.ts";
  import * as Dialog from "./ui/dialog/index.ts";
  import Badge from "./ui/badge/badge.svelte";

  let { members, memberinfos } = $props();
</script>

{#each members as member, index}
  <Dialog.Root>
    <Dialog.Trigger>
      <Card.Root
        class={`w-88 ${index % 2 == 0 ? "rotate-1" : "-rotate-1"} hover:-translate-y-2 hover:rotate-0 border hover:border-foreground hover:scale-[1.03]`}
      >
        <img src={member.image} alt="aaa" />
        <Card.Header class="text-start">
          <Card.Title>{member.name}</Card.Title>
          <Card.Description>{member.desc}</Card.Description>
          <Card.Action>
            <Badge>{member.title}</Badge>
          </Card.Action>
        </Card.Header>
        <Card.Content>
          <p class="text-wrap">{member.text}</p>
        </Card.Content>
      </Card.Root>
    </Dialog.Trigger>
    <Dialog.Content>
      <Dialog.Header>
        {#if memberinfos[member.id]}
          <article>
            <p><b>name</b>: {memberinfos[member.id].name}</p>
            <p>
              <b>aka</b>:
              <span class="contents">
                {#each memberinfos[member.id].aka as aka, index}
                  {aka}{index < memberinfos[member.id].aka.length - 1
                    ? ", "
                    : ""}
                {/each}
              </span>
            </p>
            <p><b>bio</b>: {memberinfos[member.id].bio}</p>
          </article>
        {:else}
          <p>classified information 🤫</p>
        {/if}
      </Dialog.Header>
    </Dialog.Content>
  </Dialog.Root>
{/each}

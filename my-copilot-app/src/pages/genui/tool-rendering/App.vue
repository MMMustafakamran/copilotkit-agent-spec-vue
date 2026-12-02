<script setup lang="ts">
import { CopilotKitProvider } from "@copilotkit/vue/v2";
import AgentExperience from "./components/AgentExperience.vue";
</script>

<template>
  <!-- CHANGED: doc runtime-url="/api/copilotkit" 404s on Vite; harness page runtime 8602 /tool-rendering = the page's agent.py (8601 /tool-rendering/langgraph/path_to_my_agent). -->
  <CopilotKitProvider runtime-url="http://localhost:8602/tool-rendering/api/copilotkit"><AgentExperience /></CopilotKitProvider>
</template>

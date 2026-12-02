<script setup lang="ts">
import { CopilotChat, CopilotKitProvider } from "@copilotkit/vue/v2";
// HARNESS: the HITL overview shows MeetingApproval.vue only ("Mount the registration component beneath CopilotKitProvider"); provider + chat from the quickstart.
import MeetingApproval from "../components/interact/hitl/MeetingApproval.vue";
</script>

<template>
  <!-- CHANGED: runtime-url -> harness page runtime 8602 /hitl (the page's ClientTool agent, backend/page_hitl/agent.py on 8601) -->
  <CopilotKitProvider runtime-url="http://localhost:8602/hitl/api/copilotkit">
    <MeetingApproval />
    <CopilotChat />
  </CopilotKitProvider>
</template>

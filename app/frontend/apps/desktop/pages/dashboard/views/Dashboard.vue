<!-- Copyright (C) 2012-2025 Zammad Foundation, https://zammad-foundation.org/ -->
<script setup lang="ts">
import { useSessionStore } from '#shared/stores/session.ts'
import LayoutMain from '#desktop/components/layout/LayoutMain.vue'
import TicketsTodayWidget from '#desktop/components/TicketsTodayWidget/TicketsTodayWidget.vue'

const session = useSessionStore()
</script>

<template>
  <LayoutMain>
    Hello, {{ session.user?.fullname }}!
    <!-- Tickets Today Widget -->
    <TicketsTodayWidget />

    <div class="bg-test h-20">TEST</div>
  </LayoutMain>
</template>

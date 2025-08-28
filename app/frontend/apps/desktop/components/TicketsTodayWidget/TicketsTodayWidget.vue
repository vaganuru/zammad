<template>
  <div class="tickets-today-widget">
    <h3>Tickets Created Today</h3>
    <div v-if="loading">Loading...</div>
    <div v-else-if="error" class="error">{{ error.message }}</div>
    <ul v-else>
      <li v-for="ticket in tickets" :key="ticket.id">
        {{ ticket.title }} ({{ ticket.state }}) - {{ formatDate(ticket.created_at) }}
      </li>
    </ul>
    <div v-if="tickets.length === 0">No tickets created today.</div>
  </div>
</template>

<script lang="ts">
import { defineComponent, computed } from 'vue';
import { useQuery } from '@vue/apollo-composable';
import { TICKETS_TODAY } from 'shared/graphql/queries/ticketsToday';

export default defineComponent({
  name: 'TicketsTodayWidget',
  setup() {
    const { result, loading, error } = useQuery(TICKETS_TODAY);

    const tickets = computed(() =>
      result.value?.ticketsToday?.edges.map((edge: any) => edge.node) || []
    );

    const formatDate = (dateStr: string) =>
      new Date(dateStr).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });

    return {
      tickets,
      loading,
      error,
      formatDate,
    };
  },
});
</script>

<style scoped>
.tickets-today-widget {
  padding: 1rem;
  background-color: var(--widget-bg);
  border-radius: 8px;
}

.tickets-today-widget h3 {
  margin-bottom: 0.5rem;
}

.error {
  color: red;
}
</style>

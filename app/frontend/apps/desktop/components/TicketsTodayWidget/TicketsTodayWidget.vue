<template>
  <div class="tickets-today-widget p-4 border rounded shadow">
    <h3 class="text-lg font-semibold mb-2">Tickets Created Today</h3>

    <div v-if="loading" class="text-gray-500">Loading...</div>
    <div v-else-if="error" class="text-red-500">{{ error.message }}</div>

    <ul v-else>
      <li
        v-for="ticket in tickets"
        :key="ticket.id"
        class="py-1 border-b last:border-b-0"
      >
        <strong>{{ ticket.title }}</strong>
        <span class="text-sm text-gray-600">
          ({{ ticket.state?.name || 'No state' }}) - {{ formatDate(ticket.createdAt) }}
        </span>
      </li>
    </ul>

    <div v-if="tickets.length === 0" class="text-gray-500 mt-2">
      No tickets created today.
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useQuery } from '@vue/apollo-composable'
import { TICKETS_TODAY } from '#shared/graphql/queries/ticketsToday'

interface Ticket {
  id: string
  title: string
  createdAt: string
  state?: {
    id: string
    name: string
  }
}

const { result, loading, error } = useQuery(TICKETS_TODAY)

const tickets = ref<Ticket[]>([])

result.value?.ticketsToday?.edges.forEach((edge: any) => {
  tickets.value.push(edge.node)
})

function formatDate(dateStr: string) {
  return new Date(dateStr).toLocaleString()
}
</script>

<style scoped>
.tickets-today-widget {
  background-color: #f9fafb;
}
</style>

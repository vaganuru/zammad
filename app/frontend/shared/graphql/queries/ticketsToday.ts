import { gql } from '@apollo/client/core';

export const TICKETS_TODAY = gql`
  query TicketsToday {
    ticketsToday {
      edges {
        node {
          id
          title
          state
          created_at
        }
      }
    }
  }
`;

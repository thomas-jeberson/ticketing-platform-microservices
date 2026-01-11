package com.example.thomas.inventoryservice.service;

import com.example.thomas.inventoryservice.entity.Event;
import com.example.thomas.inventoryservice.entity.Venue;
import com.example.thomas.inventoryservice.repository.EventRepository;
import com.example.thomas.inventoryservice.repository.VenueRepository;
import com.example.thomas.inventoryservice.response.EventInventoryResponse;
import com.example.thomas.inventoryservice.response.VenueInventoryResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Slf4j
public class InventoryService {
    private final EventRepository eventRepository;
    private final VenueRepository venueRepository;

    @Autowired
    public InventoryService(VenueRepository venueRepository, EventRepository eventRepository) {
        this.venueRepository = venueRepository;
        this.eventRepository = eventRepository;
    }

    public List<EventInventoryResponse> getAllEvents(){
        final List<Event>events=eventRepository.findAll();
        return events.stream().map(event -> new EventInventoryResponse().builder()
                .event(event.getName())
                .capacity(Long.valueOf(event.getLeftCapacity()))
                .venue(event.getVenue())
                .build()).collect(Collectors.toList());
    }

    public VenueInventoryResponse getVenueInformation(final Long venueId){
        final Venue venue=venueRepository.findById(venueId).orElse(null);
        return VenueInventoryResponse.builder()
                .venueId(venue.getId())
                .venueName(venue.getName())
                .totalCapacity(Long.valueOf(venue.getTotalCapacity()))
                .build();

    }

    public EventInventoryResponse getEventInventory(final Long eventId) {
        final Event event = eventRepository.findById(eventId).orElse(null);

        return EventInventoryResponse.builder()
                .event(event.getName())
                .capacity(Long.valueOf(event.getLeftCapacity()))
                .venue(event.getVenue())
                .ticketPrice(event.getTicketPrice())
                .eventId(event.getId())
                .build();
    }

    public void updateEventCapacity(final Long eventId, final Long ticketsBooked) {
        final Event event = eventRepository.findById(eventId).orElse(null);
        event.setLeftCapacity((int) (event.getLeftCapacity() - ticketsBooked));
        eventRepository.saveAndFlush(event);
        log.info("Event capacity updated for eventId {}: new capacity {}", eventId, event.getLeftCapacity());
    }
}

package com.example.thomas.inventoryservice.repository;

import com.example.thomas.inventoryservice.entity.Event;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EventRepository extends JpaRepository<Event,Long> {
}

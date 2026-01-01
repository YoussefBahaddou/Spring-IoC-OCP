package com.youssef.ioc.service;

import com.youssef.ioc.persistence.*;
import jakarta.annotation.PostConstruct;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component("calculatorService")
public class CalculatorServiceImpl implements ICalculatorService {
    @Autowired
    private IDataService dao;
    @Override
    public double calcul() { return dao.getValue() * 10; }
    @PostConstruct
    private void init() {
        System.out.println("[TRACE] DAO injecté = " + dao.getClass().getSimpleName());
    }
}

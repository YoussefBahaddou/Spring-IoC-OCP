package com.youssef.ioc.persistence;

import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Component;

@Component("dataService")
@Profile("prod")
public class DatabaseDataService implements IDataService {
    @Override public double getValue(){ return 500.0; }
}

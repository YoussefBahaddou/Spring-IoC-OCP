package com.youssef.ioc.persistence;

import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Component;

@Component("RestDataService")
@Profile("api")
public class RestDataService implements IDataService {
    @Override public double getValue(){ return 220.0; }
}

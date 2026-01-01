package com.youssef.ioc.persistence;

import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

@Primary
@Component("dao2")
public class CloudDataService implements IDataService {
    @Override public double getValue(){ return 150.0; }
}

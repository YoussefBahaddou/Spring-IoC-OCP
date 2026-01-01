package com.youssef.ioc.persistence;

import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Component;

@Component("FileDataService")
@Profile("file")
public class FileDataService implements IDataService {
    @Override public double getValue(){ return 180.0; }
}

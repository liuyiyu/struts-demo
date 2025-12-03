package com.example.newapp.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;
import org.springframework.web.servlet.view.tiles3.TilesConfigurer;
import org.springframework.web.servlet.view.tiles3.TilesViewResolver;

/**
 * Spring MVC Configuration
 * Configures component scanning, view resolvers, and Apache Tiles integration
 */
@Configuration
@EnableWebMvc
@ComponentScan(basePackages = "com.example.newapp")
public class WebMvcConfig implements WebMvcConfigurer {

    /**
     * Configure static resource handling
     * Maps /resources/** to /resources/ directory
     */
    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/resources/**")
                .addResourceLocations("/resources/");
    }

    /**
     * Configure Apache Tiles
     * Loads tiles definitions from /WEB-INF/tiles/tiles.xml
     */
    @Bean
    public TilesConfigurer tilesConfigurer() {
        TilesConfigurer tilesConfigurer = new TilesConfigurer();
        tilesConfigurer.setDefinitions("/WEB-INF/tiles/tiles.xml");
        tilesConfigurer.setCheckRefresh(true);
        tilesConfigurer.setValidateDefinitions(false); // Allow missing tiles.xml for testing
        return tilesConfigurer;
    }

    /**
     * Primary View Resolver - Apache Tiles
     * Resolves view names to Tiles definitions
     * Order 0 = highest priority
     */
    @Bean
    public ViewResolver tilesViewResolver() {
        TilesViewResolver resolver = new TilesViewResolver();
        resolver.setOrder(0);
        return resolver;
    }

    /**
     * Fallback View Resolver - JSP
     * Resolves view names to JSP files when Tiles definition not found
     * Order 1 = lower priority
     */
    @Bean
    public ViewResolver jspViewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setViewClass(JstlView.class);
        resolver.setPrefix("/WEB-INF/jsp/");
        resolver.setSuffix(".jsp");
        resolver.setOrder(1);
        return resolver;
    }
}

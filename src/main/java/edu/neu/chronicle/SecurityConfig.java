package edu.neu.chronicle;

import org.springframework.context.annotation.*;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.LoginUrlAuthenticationEntryPoint;
import org.springframework.security.web.servlet.util.matcher.PathPatternRequestMatcher;
import org.springframework.security.web.header.writers.ReferrerPolicyHeaderWriter.ReferrerPolicy;

@Configuration
class SecurityConfig {
    @Bean
    static PasswordEncoder passwordEncoder() { return new BCryptPasswordEncoder(11); }

    @Bean
    SecurityFilterChain security(HttpSecurity http, AccountService accounts) throws Exception {
        var activeMember=new org.springframework.web.filter.OncePerRequestFilter() {
            @Override
            protected boolean shouldNotFilter(jakarta.servlet.http.HttpServletRequest request) {
                String path=request.getServletPath();
                return path.startsWith("/media/") || path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/vendor/");
            }

            @Override
            protected void doFilterInternal(jakarta.servlet.http.HttpServletRequest request,
                    jakarta.servlet.http.HttpServletResponse response,jakarta.servlet.FilterChain chain)
                    throws java.io.IOException,jakarta.servlet.ServletException {
                var auth=org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication();
                if(auth != null && !(auth instanceof org.springframework.security.authentication.AnonymousAuthenticationToken)
                        && !accounts.enabled(auth.getName())) {
                    new org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler()
                        .logout(request,response,auth);
                }
                chain.doFilter(request,response);
            }
        };
        return http
            .addFilterBefore(activeMember,org.springframework.security.web.access.intercept.AuthorizationFilter.class)
            .authorizeHttpRequests(auth->auth
                .requestMatchers("/admin/**","/admin").hasRole("ADMIN")
                .requestMatchers("/account/**","/account","/api/me/**").authenticated()
                .requestMatchers(HttpMethod.GET,"/**").permitAll()
                .requestMatchers(HttpMethod.POST,"/register","/login").permitAll()
                .anyRequest().denyAll())
            .formLogin(form->form.loginPage("/login").defaultSuccessUrl("/account",false).permitAll())
            .logout(logout->logout.logoutSuccessUrl("/").permitAll())
            .exceptionHandling(e->e.defaultAuthenticationEntryPointFor(
                (req,res,ex)->res.sendError(401),PathPatternRequestMatcher.withDefaults().matcher("/api/me/**"))
                .authenticationEntryPoint(new LoginUrlAuthenticationEntryPoint("/login")))
            .headers(h->h.contentSecurityPolicy(p->p.policyDirectives(
                "default-src 'self'; img-src 'self' data:; script-src 'self'; style-src 'self' 'unsafe-inline'; object-src 'none'; base-uri 'self'; frame-ancestors 'none'; form-action 'self'"))
                .referrerPolicy(r->r.policy(ReferrerPolicy.STRICT_ORIGIN_WHEN_CROSS_ORIGIN)))
            .httpBasic(AbstractHttpConfigurer::disable).build();
    }
}


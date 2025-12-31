package tp.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import tp.dao.CityDAO;
import tp.dao.CountryDAO;
import tp.dao.DB;
import tp.domain.City;
import tp.domain.Country;

import java.io.IOException;
import java.util.Set;

import org.hibernate.Session;

/**
 * Servlet implementation class MyServlet
 */
@WebServlet(name = "MyServlet", urlPatterns = {"/countries", "/cities"})
public class MyServlet extends HttpServlet {
	private Session session;
	
	private static final long serialVersionUID = 1L;
    
	@Override
    public void init() throws ServletException {
        super.init();
        // Créer une session unique pour l'application
        session = DB.getSession();
        // Stocker la session dans le contexte de l'application
        getServletContext().setAttribute("hibernateSession", session);
    }
	
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MyServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String path = request.getServletPath();
        String action = request.getParameter("action");
        
        try {
            if ("/countries".equals(path)) {
                handleCountryRequests(request, response, action);
            } else if ("/cities".equals(path)) {
                handleCityRequests(request, response, action);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur: " + e.getMessage());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
    
    /**
     * Gestion des requêtes pour les pays
     */
    private void handleCountryRequests(HttpServletRequest request, HttpServletResponse response, String action) 
            throws ServletException, IOException {
        
        CountryDAO dao = new CountryDAO(session);
        
        if (action == null || "list".equals(action)) {
            // Lister tous les pays
            Set<Country> countries = dao.get();
            request.setAttribute("countries", countries);
            request.getRequestDispatcher("/countries.jsp").forward(request, response);
            
        } else if ("add".equals(action)) {
            // Afficher le formulaire d'ajout
            request.setAttribute("mode", "add");
            request.setAttribute("type", "country");
            request.getRequestDispatcher("/form.jsp").forward(request, response);
            
        } else if ("edit".equals(action)) {
            // Afficher le formulaire de modification
            Integer id = Integer.parseInt(request.getParameter("id"));
            Country country = dao.get(id);
            request.setAttribute("country", country);
            request.setAttribute("mode", "edit");
            request.setAttribute("type", "country");
            request.getRequestDispatcher("/form.jsp").forward(request, response);
            
        } else if ("save".equals(action)) {
            // Sauvegarder un pays (ajout ou modification)
            String countryName = request.getParameter("country");
            String idStr = request.getParameter("id");
            
            if (idStr == null || idStr.isEmpty()) {
                dao.add(countryName);
                request.setAttribute("message", "Pays ajouté avec succès!");
            } else {
                // Modification
                Integer id = Integer.parseInt(idStr);
                    dao.edit(id,countryName);
                    request.setAttribute("message", "Pays modifié avec succès!");
            }
            
            // Rediriger vers la liste
            response.sendRedirect(request.getContextPath() + "/countries?action=list");
            return;
            
        } else if ("delete".equals(action)) {
            // Supprimer un pays
            Integer id = Integer.parseInt(request.getParameter("id"));
            boolean success = dao.delete(id);
            
            if (success) {
                request.setAttribute("message", "Pays supprimé avec succès!");
            } else {
                request.setAttribute("error", "Erreur lors de la suppression du pays");
            }
            
            // Rediriger vers la liste
            response.sendRedirect(request.getContextPath() + "/countries?action=list");
            return;
            
        } else if ("view".equals(action)) {
            // Voir les détails d'un pays avec ses villes
            Integer id = Integer.parseInt(request.getParameter("id"));
            Country country = dao.get(id);
            
            // Initialiser la collection de villes (lazy loading)
            if (country != null) {
                country.getCities().size(); // Force le chargement
            }
            
            request.setAttribute("country", country);
            request.getRequestDispatcher("/cities.jsp").forward(request, response);
        }
    }
    
    /**
     * Gestion des requêtes pour les villes
     */
    private void handleCityRequests(HttpServletRequest request, HttpServletResponse response, String action) 
            throws ServletException, IOException {
        
        CityDAO cityDAO = new CityDAO(session);
        CountryDAO countryDAO = new CountryDAO(session);
        
        if (action == null || "list".equals(action)) {
            // Lister toutes les villes
            Set<City> cities = cityDAO.get();
            request.setAttribute("cities", cities);
            request.getRequestDispatcher("/cities-all.jsp").forward(request, response);
            
        } else if ("add".equals(action)) {
            // Afficher le formulaire d'ajout de ville
            Integer countryId = Integer.parseInt(request.getParameter("countryId"));
            Country country = countryDAO.get(countryId);
            
            request.setAttribute("country", country);
            request.setAttribute("mode", "add");
            request.setAttribute("type", "city");
            request.getRequestDispatcher("/form.jsp").forward(request, response);
            
        } else if ("edit".equals(action)) {
            // Afficher le formulaire de modification de ville
            Integer id = Integer.parseInt(request.getParameter("id"));
            City city = cityDAO.get(id);
            
            // Charger tous les pays pour le select
            Set<Country> countries = countryDAO.get();
            
            request.setAttribute("city", city);
            request.setAttribute("countries", countries);
            request.setAttribute("mode", "edit");
            request.setAttribute("type", "city");
            request.getRequestDispatcher("/form.jsp").forward(request, response);
            
        } else if ("save".equals(action)) {
            // Sauvegarder une ville (ajout ou modification)
            String cityName = request.getParameter("city");
            String idStr = request.getParameter("id");
            Integer countryId = Integer.parseInt(request.getParameter("countryId"));
            
            if (idStr == null || idStr.isEmpty()) {
                // Ajout d'une nouvelle ville
                    cityDAO.add(cityName, countryId);
                    request.setAttribute("message", "Ville ajoutée avec succès!");            
            } else {
                // Modification d'une ville existante
                Integer id = Integer.parseInt(idStr);
                cityDAO.edit(id,cityName);
                request.setAttribute("message", "Ville modifiée avec succès!");
            }
            
            // Rediriger vers les villes du pays
            response.sendRedirect(request.getContextPath() + "/countries?action=view&id=" + countryId);
            return;
            
        } else if ("delete".equals(action)) {
            // Supprimer une ville
            Integer id = Integer.parseInt(request.getParameter("id"));
            Integer countryId = Integer.parseInt(request.getParameter("countryId"));
            
            boolean success = cityDAO.delete(id);
            
            if (success) {
                request.setAttribute("message", "Ville supprimée avec succès!");
            } else {
                request.setAttribute("error", "Erreur lors de la suppression de la ville");
            }
            
            // Rediriger vers les villes du pays
            response.sendRedirect(request.getContextPath() + "/countries?action=view&id=" + countryId);
            return;
        }
    }
    
    @Override
    public void destroy() {
        // Fermer la session lors de la destruction de la servlet
        if (session != null && session.isOpen()) {
            session.close();
            System.out.println("Session Hibernate fermée");
        }
        DB.closeSessionFactory();
        super.destroy();
    }

}

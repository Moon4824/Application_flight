<?php

use app\controllers\ApiExampleController;
use app\controllers\WelcomeController;
use app\middlewares\CsrfMiddleware;
use app\middlewares\SecurityHeadersMiddleware;
use flight\Engine;
use flight\net\Router;

/** 
 * @var Router $router 
 * @var Engine $app
 */

// $app->register('productController', ApiExampleController::class, [ $app ]); 

// This wraps all routes in the group with the SecurityHeadersMiddleware
$router->group('', function(Router $router) use ($app) {

	// $router->get('/', function() use ($app) {
	// 	$app->render('welcome', [ 'message' => 'Niova ? You are gonna do great things!' ]);
	// });

	$welcome_controller = new WelcomeController();
	$router->get('/',[$welcome_controller,'home']);
	$router->get('/mini-template', [ $welcome_controller, 'home' ]);
	$router->get('/produit/@id:[0-9]', [ $welcome_controller, 'productDetail' ]);
	$router->get('/addProduct', function() use ($app) {
    	$app->render('addProduct');
	});
	$router->post('/ajouter-produit',[ $welcome_controller,'ajout_Product' ]);

	$router->get('/route-iray', function() use ($app) {
		echo '<h1>route iray!</h1>';
	});
	
	$router->get('/hello-world/@name', function($name) {
		echo '<h1>Hello world! Oh hey '.$name.'!</h1>';
	});

	$router->group('/api', function() use ($router) {
		$router->get('/users', [ ApiExampleController::class, 'getUsers' ]);
		$router->get('/users/@id:[0-9]', [ ApiExampleController::class, 'getUser' ]);
		$router->post('/users/@id:[0-9]', [ ApiExampleController::class, 'updateUser' ]);
	});

	
	
	}, [ SecurityHeadersMiddleware::class, CsrfMiddleware::class ]);
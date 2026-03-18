<?php

namespace App\Controllers;

use App\Models\User;
use App\Services\AuthService;

class UserController
{
    private AuthService $auth;

    public function __construct(AuthService $auth)
    {
        $this->auth = $auth;
    }

    public function index(): Response
    {
        $users = User::all();
        return $this->render('users/index', ['users' => $users]);
    }

    public function show(int $id): Response
    {
        $user = User::find($id);
        $this->authorize($user);
        return $this->render('users/show', ['user' => $user]);
    }

    private function authorize(User $user): void
    {
        $this->auth->checkPermission($user);
    }

    private function render(string $template, array $data = []): Response
    {
        return new Response($template, $data);
    }
}

function helper(string $name): string
{
    return formatName($name);
}

function formatName(string $name): string
{
    return trim($name);
}

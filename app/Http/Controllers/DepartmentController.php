<?php

namespace App\Http\Controllers;

use App\Models\Department;
use Illuminate\Http\Request;

class DepartmentController extends Controller
{
    // 1. عرض كل الأقسام (مفيد لصفحة التسجيل وللوحة تحكم الدكتور)
    public function index()
    {
        $departments = Department::withCount('subjects')->orderBy('id', 'asc')->get();

        return response()->json([
            'total_departments' => $departments->count(),
            'data' => $departments,
        ], 200);
    }

    // 2. إضافة قسم جديد (زي CS, IS)
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255|unique:departments,name',
            'code' => 'nullable|string|max:20|unique:departments,code',
        ]);

        $department = Department::create([
            'name' => $validated['name'],
            'code' => isset($validated['code']) ? strtoupper($validated['code']) : null,
        ]);

        return response()->json([
            'message' => 'Department created successfully.',
            'data' => $department,
        ], 201);
    }

    // 3. تعديل بيانات قسم
    public function update(Request $request, $id)
    {
        $department = Department::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255|unique:departments,name,' . $department->id,
            'code' => 'nullable|string|max:20|unique:departments,code,' . $department->id,
        ]);

        $department->update([
            'name' => $validated['name'] ?? $department->name,
            'code' => array_key_exists('code', $validated)
                ? ($validated['code'] ? strtoupper($validated['code']) : null)
                : $department->code,
        ]);

        return response()->json([
            'message' => 'Department updated successfully.',
            'data' => $department,
        ], 200);
    }

    // 4. مسح قسم
    public function destroy($id)
    {
        $department = Department::findOrFail($id);
        $department->delete();

        return response()->json([
            'message' => 'Department deleted successfully.',
        ], 200);
    }
}
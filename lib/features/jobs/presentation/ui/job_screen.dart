import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_projects/core/di/service_locator.dart';
import 'package:flutter_projects/features/jobs/presentation/ui/widgets/job_card.dart';
import '../../../../core/routes/app_routes.dart';
import '../cubit/job_cubit.dart';
import '../cubit/job_state.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<JobCubit>()..fetchJobs(),
      child: const _JobsView(),
    );
  }
}

class _JobsView extends StatefulWidget {
  const _JobsView();

  @override
  State<_JobsView> createState() => _JobsViewState();
}

class _JobsViewState extends State<_JobsView> {
  final _searchController = TextEditingController();
  String? _employmentType;

  void _search() {
    context.read<JobCubit>().fetchJobs(
      query: _searchController.text.trim(),
      employmentType: _employmentType,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jobs')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Search jobs',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                    onPressed: () {
                      _searchController.clear();
                      _search();
                    },
                    icon: const Icon(Icons.clear))
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (final t in ['Full Time', 'Part Time', 'Intern'])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(t),
                      selected: _employmentType == t,
                      onSelected: (selected) {
                        setState(() => _employmentType = selected ? t : null);
                        _search();
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<JobCubit, JobState>(
              builder: (context, state) {
                return switch (state) {
                  JobInitial() || JobLoading() =>
                  const Center(child: CircularProgressIndicator()),
                  JobEmpty() => const Center(child: Text('No jobs found')),
                  JobError(:final message) => Center(child: Text(message)),
                  JobSuccess(:final jobs) => ListView.builder(
                    itemCount: jobs.length,
                    itemBuilder: ( _, i) => JobCard(
                        job: jobs[i], 
                        onTap: ()=>Navigator.pushNamed(
                          context,
                          AppRoutes.jobDetailsScreen,
                          arguments: jobs[i],

                        )
                    ),
                  ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}
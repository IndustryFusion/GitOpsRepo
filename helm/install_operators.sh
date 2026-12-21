#!/bin/bash
#
# Copyright (c) 2026 IndustryFusion Foundation
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#   http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#


NAMESPACE="${NAMESPACE:-iff50}"

printf "\n"
printf "\033[1mCreating namespace: ${NAMESPACE}\n"
printf -- "------------------------\033[0m\n"

kubectl create ns "${NAMESPACE}"

printf "\n"
printf "\033[1mInstalling MongoDB Operator\n"
printf -- "------------------------\033[0m\n"

helm repo add mongodb https://mongodb.github.io/helm-charts
helm install community-operator mongodb/community-operator --namespace "${NAMESPACE}"

printf -- "\033[1mOperators installed successfully.\033[0m\n"
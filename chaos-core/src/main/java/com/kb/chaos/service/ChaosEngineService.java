package com.kb.chaos.service;

import io.kubernetes.client.openapi.ApiClient;
import io.kubernetes.client.openapi.ApiException;
import io.kubernetes.client.openapi.apis.CoreV1Api;
import io.kubernetes.client.openapi.models.V1Pod;
import io.kubernetes.client.openapi.models.V1PodList;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ChaosEngineService {
    
    @Autowired
    private ApiClient kubernetesClient;
    
    @Autowired
    private CoreV1Api coreV1Api;
    
    public List<V1Pod> getPodsInNamespace(String namespace) throws ApiException {
        V1PodList podList = coreV1Api.listNamespacedPod(namespace, null, null, null, null, null, null, null, null, null, null);
        return podList.getItems();
    }
    
    public void deletePod(String namespace, String podName) throws ApiException {
        coreV1Api.deleteNamespacedPod(podName, namespace, null, null, null, null, null, null);
    }
    
    public boolean isPodRunning(String namespace, String podName) throws ApiException {
        V1Pod pod = coreV1Api.readNamespacedPod(podName, namespace, null);
        return "Running".equals(pod.getStatus().getPhase());
    }
}

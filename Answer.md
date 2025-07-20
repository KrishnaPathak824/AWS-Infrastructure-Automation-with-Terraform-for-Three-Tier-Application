# Assignment:

### 1.

- Create ECR
- ECR must be encrypted with your own KMS Key.
- Upload your Docker image(frontend,backend).
- Show the image scanned result.
- Also configure Life Cycle policy to delete untagged ECR Images older than 1 month.

**_Answer:_**

- **_ECR is a container registry service provided by AWS that allows us to store, manage, and deploy Docker container images._**

- Navigate to the ECR service in the AWS console.

![alt text](image.png)

- Create a new proivate repository for `krishna/frontend` and used the custom managed KMS key i had created for encryption.

![alt text](image-1.png)

- I selected the KMS key I had created in previous assignment for encryption.

![alt text](image-2.png)

- Enabled the image scanning feature to scan images for vulnerabilities when pushed to the repository.

![alt text](image-3.png)

- The push command for the image is provided by the AWS console after creating the repository.

![alt text](image-4.png)

- I pushed the Docker image to the ECR repository using the provided command.

![alt text](image-5.png)

- The image was successfully pushed to the ECR repository.

![alt text](image-6.png)

- The image scanning result shows that the image is free from vulnerabilities.

![alt text](image-7.png)

- Created a lifecycle policy to delete untagged images older than 1 month.

![alt text](image-19.png)

- The lifecycle policy was successfully created.

![alt text](image-20.png)

- Similarly created another repository for `krishna/backend1` and used the same KMS key for encryption.

![alt text](image-10.png)

- And also enabled the image scanning feature during push.

![alt text](image-12.png)

- The push command for the backend1 image to the ECR repository was done to push the Docker image.

![alt text](image-14.png)

- The image was successfully pushed to the ECR repository.

![alt text](image-13.png)

- The image scanning result shows that the backend1 image is also free from vulnerabilities.

![alt text](image-15.png)

- The lifecycle policy for the backend1 repository was also created to delete untagged images older than 1 month.

![alt text](image-21.png)

![alt text](image-22.png)

- The backend2 was also created with the same steps as backend1 and the image was pushed successfully.

- The image scan showed no vulnerabilities.

![alt text](image-18.png)

---

### 2.

- Deploy your frontend application and backend application in ECS using EC2 launch type
- Use Images from ECR
- Network Mode: awsvpc
- Use Service Connect to connect your frontend to backend
- Browse your Frontend with endpoint frontend.<yourname>.devsec………….
- (should direct http to https)

**_Answer:_**

1. **_Created a new ECS cluster without any infrastructure._**

![alt text](image-23.png)

![alt text](image-24.png)

2. **_Previously made launch template was updated to include the new cluster to the ecs configuration._**

![alt text](image-25.png)

3. **_The existing ASG was also updated to use the new launch template._**

![alt text](image-26.png)

4. **_Then the Capacity provider was created for the ECS cluster._**

![alt text](image-27.png)

- The capacity was created with the ASG that was updated with the new launch template.

![alt text](image-28.png)

- The capacity provider was successfully created.

![alt text](image-29.png)

- The capacity provider was attached to the ECS cluster.

![alt text](image-30.png)

5. **_The task definition for the frontend service was created._**

![alt text](image-31.png)

- The task definition was created with network mode set to `awsvpc` and the CPU set to 1 and memory set to 3 GB.

- But I later changed the CPU to .2 vCPU and memory to 512 MB.

![alt text](image-34.png)

- Added the ECR image of frontend for the frontend container and set the container port to 80.

![alt text](image-33.png)

- The task definition was successfully created.

![alt text](image-35.png)

6. **_The task definition for the backend was created._**

- Created the task definition with network mode set to `awsvpc` and the CPU set to 1 and memory set to 3 GB.

- Later changed the CPU to .25 vCPU and memory to 512 MB as the task were going in provisioning state due to high CPU and memory allocation.

![alt text](image-36.png)

- Created two containers for the backend service:

- Added the ECR image of backend1 for the backend1 container and set the container port to 3000.

![alt text](image-37.png)

- Added the ECR image of backend2 for the backend2 container and set the container port to 3001.

![alt text](image-38.png)

- The task definition was successfully created.

![alt text](image-39.png)

7. **_The ECS service for the frontend was created._**

- The service was created with the frontend task definition `krishna-frontend-taskdefinition`.

![alt text](image-40.png)

- The capacity provider strategy was used to select the capacity provider created earlier.

![alt text](image-41.png)

- Added the vpc that was created by our group the public subnets were selected. The security group was also selected that allows inbound traffic on port 80, 443,3000 and 3001.

![alt text](image-45.png)

8. **_The namespace was created for the frontend and backend services._**

- The name space was created with instance discovery as API calls and DNS queries in VPCs which allows the frontend service to discover the backend services in the VPC.

![alt text](image-46.png)

- The namespace was successfully created.

![alt text](image-47.png)

- The service connect was enabled for the frontend service to connect to the backend service. The namespace created was selected.

- The service connect configuration for frontend was set to Client side only as the frontend service

![alt text](image-44.png)

- The service was successfully created.

![alt text](image-48.png)

- The task was successfully running.

![alt text](image-49.png)

9. **_The ECS service for the backend was created._**

The backend service was created similarly to the frontend service.

- The service was created with the backend task definition `krishna-backend-task`.

![alt text](image-51.png)

- The capacity provider strategy was used to select the capacity provider created earlier.

![alt text](image-52.png)

![alt text](image-53.png)

- The client and server service connect configuration was as the backend

![alt text](image-54.png)

- The service connect port alias was created for the both backend containers to allow the frontend service to connect to the backend services.

![alt text](image-55.png)

- The service was successfully created.

![alt text](image-56.png)

- The task definition defined in the service was successfully running.

![alt text](image-57.png)

8. **_The ALB was created for the frontend service._**

- Navigated to Load Balancers in the AWS console and created a new Application Load Balancer.

![alt text](image-58.png)

- Chose the application load balancer which is used to route traffic to the frontend service.

![alt text](image-59.png)

- The load balancer was created with internet facing as the frontend service needs to be accessible from the internet.

![alt text](image-60.png)

- The vpc that was created by our group was selected and the public subnets were selected and the existing security group.

![alt text](image-61.png)

![alt text](image-62.png)

9. **_The target group was created for the load balancer to route traffic to the frontend service._**

- The target group was created with the target type as IP.

![alt text](image-63.png)

- The protocol was set to HTTP and the port was set to 80.

![alt text](image-64.png)

- The health check path was set to `/` to check the health of the frontend service.

![alt text](image-65.png)

![alt text](image-66.png)

- The IP address was not given as the IP address is automatically assigned by the ECS service because the network mode is set to `awsvpc`.

![alt text](image-67.png)

- The listeners are added to the load balancer to route traffic to the target group.

- The listener for HTTP and HTTPS was created which targets the target group created earlier.

![alt text](image-68.png)

- The SSL certificate was selected for the HTTPS listener from the ACM. Selected the certificate that was created in the previous assignment.

![alt text](image-69.png)

- The load balancer was successfully created.

![alt text](image-70.png)

- The loadbalancer was added to the frontend service and the listener rule for HTTP was added.

![alt text](image-71.png)

- The service were running successfully.

![alt text](image-78.png)

- Used the load balancer DNS name to access the frontend service.

- The frontend service was successfully accessed using the load balancer DNS name in the browser.

![alt text](image-76.png)

- The HTTP listener was edited to redirect HTTP traffic to HTTPS.

![alt text](image-72.png)

- The HTTP listener rule was added to redirect HTTP traffic to HTTPS.

![alt text](image-73.png)

- The HTTP traffic was successfully redirected to HTTPS.

![alt text](image-74.png)

10.**_A record was created within the hosted zone `krishnapathak.devsecops.prajesh.com.np` and created a subdomain._**

- The record was created with the type CNAME and the value was set to the load balancer DNS name and the subdomain was set to `frontend.krishnapathak.devsecops.prajesh.com.np`.

![alt text](image-75.png)

- The record was successfully created and it was accessed in the browser.

![alt text](image-77.png)

- It was successfully running at `frontend.krishnapathak.devsecops.prajesh.com.np`.

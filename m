Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CB5606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2NVQIa+v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DADA21124B1;
	Wed, 16 Dec 2026 08:05:50 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011001.outbound.protection.outlook.com [40.107.208.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5583F10E1DA
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:27:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gu5GCl15/OMGCX7Rka4FQXulAGPxAVdRqyJ3XdFUHx56kBfLJkEFp5NcBqUgtFbynUaUXPw/WUy5pWWEmbzfxYtCM5mGTM0gGdLQ6GwprpBeX8ZL74sier46ukoWdOTpPkZX+8et/NvyCePL60EedHuHYxvBtFtsZX4Kp+B1ezmRpXvAJnzWhDMb5YSk4UoQuUv5xJ2Z7SbEz4gkssCFniiDQfNOhag+kE++GZ4IYR8SPOJjP/TFFdUyz7mCSICOHIp83s0WeUprRuPZQ9Jiecp+NiJjMhx9ZWY2QE+k7aSujzLQrY/Q/pmV8asAH4qqNXo0Ui7R17QYT3Q9qJNUEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j3iaPtwegyzArkw/GC2n0QxW7rHGbVPUgVrZrPACXs4=;
 b=ZWEJP6tDpkQOr2IXFKlipYd+2G6uZwkrwqCHIrQ72xZtVm8GNK2yCxF1MnX861S04o6xj+Zeg70ghz/tyb1xORgocFCU4usgTjhpOKmMAUrVie8P8naI00CPWG/g8xvhTYMcGCDNbNVlBFa4Lj/X0DaXUoWDgy5ZrVfu0RpGrv5GR25TnK8+5/FdMrFPt0jnX749OyigWpasneSHdciWnMq3PV0/w9K9mhzL27asH9K70IxDw9xWKgUK6jCxpKcj8diG9kJRwQD4qutwg8BOoLJD9ZGlfzpKK0PWL8sEu1P9/Oj7saYVLZujH58RbA7ws3MDo7RovGgWj9HGWFdphw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j3iaPtwegyzArkw/GC2n0QxW7rHGbVPUgVrZrPACXs4=;
 b=2NVQIa+vW2tPVapJMl+EQAJJu6HjNy81K2EdqyYEMmNn8zyac9yKk+pQU3mIif89LjEO9sFyHGjoC/4rMQz5WSZJpZ71PkFuybJCZbgk+SLpL+XLE/rQq8sW/j4Ut5ezGwVknWcdZ6m1k5i4SypvqdXUT+I2lZ+c9eWE3cfZ9Eo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN6PR12MB8567.namprd12.prod.outlook.com (2603:10b6:208:478::12)
 by SA3PR12MB7784.namprd12.prod.outlook.com (2603:10b6:806:317::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Tue, 15 Dec
 2026 19:27:44 +0000
Received: from MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146]) by MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 19:27:44 +0000
Message-ID: <3b62b5e4-ec9f-4465-8148-783fdb122384@amd.com>
Date: Tue, 15 Dec 2026 14:27:42 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 7/7] tests/amdgpu: check host-trap session, TMA and
 GPUVM isolation
To: Jesse Zhang <Jesse.Zhang@amd.com>, igt-dev@lists.freedesktop.org
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>, James.Zhu@amd.com
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
 <20261214092029.1179937-7-Jesse.Zhang@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <20261214092029.1179937-7-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQ1P288CA0023.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::10) To MN6PR12MB8567.namprd12.prod.outlook.com
 (2603:10b6:208:478::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN6PR12MB8567:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: 51cbcf58-7152-4d79-1962-08df5ae17e13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261021133027099003|261026135527099003|261026130827099003|261102123227099003|261022075727099003|261021123027099003|261026140227099003|261022113327099003|261021121427099003|261022115727099003|261022105027099003|261021130227099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: hxS3sg3zX2qk57mH3UULIdNIWImqQq/NXRSVepkW1XNfCvYZm5uR+UJ7YZMAhbl1Hb3CET5KbCPm8mkqaW/VtUFUPWKPA+a90WOaOayrUOokTTMN+yuNic+Yrfk0bZnbfUkWkn7X0+iSCpSgKgWZIxQwGNGtoBiim6SOPfRtf+FQmq/FaCBm6HATKvais7rRF0x1Bar+fivNQGs1w1xgtobX1EqdYHuB5gGnDKihnBMpFIl9lo/cJCh0xcyB4wtjW92tPzDLEufTSvQyCQ2bqT9D4+vuxOKp4hgs66L65H1esCtmcYP+ave+nTOyG0Gyt9aZLiybzDLgXfklpY7//KMI5Qnqh3PdFKnIwa5Vvxt4dMRooAmUCUlzAsXcwTXET4mhiqhejxo6zotoZ7trlqIsY/RNQtfgJ9PCXDugfWBhXB8MoJS/zVdLpujNvfBSWPRMUHTN/ewwQ4Ur3ub9OrZVhJ3QaXSL+zx0YshPWjXzUgsjzAdEpgGiJGRVny3zSP/iTU5tOe+deLZ85/RdvokQhey/MorJyukjns05V+IfUIixBft3cosGaLaaWiYt7LQ31dUPQw2ae3d79pJATgs+dqfNvC2/NmbOfhYl+aEpn9ssMc2bzfuoEgrPnfUiJ0E9zofxzI8C7pbh3p0kVYdg+oOmfjPD8xntdTyQDs8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8567.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261021133027099003)(261026135527099003)(261026130827099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022115727099003)(261022105027099003)(261021130227099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXJFU243dUQ2TlNGS2QwdWpzQk9HWm1ZaGgxNlBqMEZTQ0pQSGErVVFSZ1Z3?=
 =?utf-8?B?WWUrSGlsSkJoOHRDdjYvQWNpaTI0Uk4xWmtZUEFZZG9RejlqTk5xMXZUem9j?=
 =?utf-8?B?bFJ6dWk5d2huZW54UEJMKytWQjNjVnpnWmQ0bnFteWpxRFRVV2dpbVc4ZTZr?=
 =?utf-8?B?UHJPTnRsVWh4TWp2bWo4a0VveUxNenFJdmtUWWs1OVRlb3JiWWRGekJNa0l2?=
 =?utf-8?B?cWNOc1V4SktEU1dCYS9tbVNQemM0UVJZNGprR1V1TUxIajFnMVQvNWY3emdR?=
 =?utf-8?B?cmwrNWtNT2ExOVJ2YW55QkpYdk84SU1aR01TVzhLTS83cVJDK0dGdHBEczZt?=
 =?utf-8?B?K3BmRXI1a1ExWFVkQUMyQUIyZkJrS3U0VVU0ekJuaHNkM0pKYktjaGhwT2M1?=
 =?utf-8?B?WEd5blEyNndWYXdjRkFpYmE4cCtOY1J6bmtkR3lBT1laTVRKRjBIYlNhMHdx?=
 =?utf-8?B?SjBIRklZSVZnbzU0RzFUVERlY2gvZFdndFE0WW90VWlhdUs4YUNPdlp6NU9x?=
 =?utf-8?B?OW5KM3cvUjBTZWZTZmVLUkZkSUUxTUFNbEU4c0JHOHpwQ1pqT2hRRk04SHJS?=
 =?utf-8?B?dXJFZWZBQ0dDbEZHdGx1d25hNWFpSCtTMjRUdjArWHl6U3dKYmxyQUE3amVw?=
 =?utf-8?B?VFUvNFNMcCtDNWRXcXRmUHQyYXc5NWVFQjRnL3hSTytQN0tKYUZucDB6WS9F?=
 =?utf-8?B?eW05V25CYU1vbXZzZXZrL2ptSmd6SUFlenVGREYwSTJkcEtUcXFHTk83SGhD?=
 =?utf-8?B?c0l0dEJBdjBBRmZIUmt3ZHlwVnF1QnJvV1RBcW1KcHNCOGRDZWJLTHNZeW9J?=
 =?utf-8?B?cTF4UDJLTFZ1WXBpcTh0QlN2bFRUVHFGOGthL2NSU1RvdUtva0tZWVMwRHhL?=
 =?utf-8?B?NUJiWFltd096ZnVMTW51U3pFblpVdlBoenVtOU5VWmFOSVllOE9YUTJiaXQ5?=
 =?utf-8?B?UHYvSStrNWhJWnNvbGRSaE0yaFFRUEtRSTh2UURtMDJqTTAxRlplSW41UXZO?=
 =?utf-8?B?MytGVkVEMHVKZWcxYzA5T2N0RWxVWVg5elhPR0wxcGJDQTdYOHVZRjZHYUY1?=
 =?utf-8?B?RGlNR1ZzZWF0RkR2WmNhTTR2L1ZIdFhERmFRTU5kZDVSYnhCZ3ZSTmlJb1d3?=
 =?utf-8?B?allEbllQTk1vRkxGN0dvK2JnSU5teFJuZ0lLeG5BQmRWbERZcm9YY3FhU1l3?=
 =?utf-8?B?UFhKVG5YbVdDUHhGMHROT3Izb1lUV01VRDlpVE8wTFdoYVFYQzN0MmJxSitR?=
 =?utf-8?B?Rm1qc1R1RmtjZ0FZbDFBT0E4dCt1a2VmVUY1STJobEVvSWFRNk51R2wzL05P?=
 =?utf-8?B?dHZZVFVvbkR0Z2dNVFk5RFoxVTNRejMvWG9COFNZN1ZRd2lSQVFXaDQ5VUZR?=
 =?utf-8?B?dzJSdzJQZ2FjZGlaQzF4Y1JrclJsT1lucDFveVpOblovT3hxcldIeGxYMzZI?=
 =?utf-8?B?TXNSTWJ4YnNOY1FpSUl6bVNVdGxPeThGbjg4TWdYWTdLc0xLemx5eEpQNW9P?=
 =?utf-8?B?dXhaQ25ZZWd6VVJvRlByVG1MT0dRZzBkQW9iS0xxM28zZUxOcE1JMGVSMys1?=
 =?utf-8?B?Z3UrelVISlBBcnRmRHhPNmh5SGhKUHpKOWh6RjlmRFhLQ2JmZWo4WkhVTExX?=
 =?utf-8?B?cDUvTUcvY211empIQlFKaGxCOFhjblVPRmFacHZKby9aWTN1NWVhVXZZV2dC?=
 =?utf-8?B?SXpPaXhscEMyRmM5Z2lJZ1ZvaFhTMVZPQ1NQQXgxL0s0OVo4MTJjN3RKUytZ?=
 =?utf-8?B?M2d2MTZEM0EyVXFZK1paekZ6MUF4U3Fna0Z1ZGVrY3A1d1A4SVpxOGh4Wmxo?=
 =?utf-8?B?MkVEK0lHS2tQTDVQWG4vNC9lb1hSRjlVNXVqU2xaRkhEODgwalp2eE9WNzJl?=
 =?utf-8?B?dWtiQW9UQ2x1Y2hJOWJ0aVR5L21JSjBPeHZBbmVOODJGUkk2TUZOSk1yaGRI?=
 =?utf-8?B?eXh5ZU9ZUFBBYyttdkY4aUxCd25VNGVRRFJyd21oVDJVV2M2SkJuRERMYi9R?=
 =?utf-8?B?NVBDOU1ybEtkVEkzQ0lqQkwxVFpoTUhmUlVyakZNSldheHExTTFuN2VKQmo0?=
 =?utf-8?B?Q29pbWo2MGt2SndYTngvWDBtbHdyNVJOSTF0VWQ5N1Fya3hCVVJXOHNXWGlp?=
 =?utf-8?B?VERiNi9nTzN1MzNaRXE1aXZVaXQzcWkvL1lONllVYWQwbWMvbDJKWUFTakdG?=
 =?utf-8?B?cmJOcHZ1WktqcWtZTVd3bDZ0NW1vLytYNytxckhXMU5NN3I3WnNhV3FLajFD?=
 =?utf-8?B?KzY5MUp6LzhJSWRxR0NYd1NVancxUkl0UW5ydjBiKzVkS3ViWmJzeC9EWkMr?=
 =?utf-8?Q?kl7n2aLMCwKQIrc3w/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51cbcf58-7152-4d79-1962-08df5ae17e13
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8567.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:27:44.0721 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4nT8EJe/z3OlJ0FsQgqAd5y8MBDIMZ45kVlaf7Vhv5gAQi1SczvsNhj/egpS/eHE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7784
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:00:43 +0000
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026-12-14 04:19, Jesse Zhang wrote:
> Validate sampling across same-file sessions, live TMA replacement and
> independent GPUVMs. Check PC ranges and inactive sample buffers.
>
> Install the separately mapped trap handler before queue creation and
> restrict dispatches to SA0 on affected GFX11 revisions.
>
> Cc: James Zhu <James.Zhu@amd.com>
> Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian Koenig <christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
>   tests/amdgpu/amd_pcs.c | 304 ++++++++++++++++++++++++++++++++---------
>   1 file changed, 236 insertions(+), 68 deletions(-)
>
> diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
> index dc01abb5f..c81826121 100644
> --- a/tests/amdgpu/amd_pcs.c
> +++ b/tests/amdgpu/amd_pcs.c
> @@ -9,6 +9,7 @@
>   
>   #include "igt.h"
>   #include "igt_debugfs.h"
> +#include "lib/amdgpu/amd_memory.h"
>   #include "lib/amdgpu/amd_pmc.h"
>   #include "lib/amdgpu/amd_PM4.h"
>   #include "lib/amdgpu/amd_registers.h"
> @@ -332,9 +333,11 @@ static void test_recovery(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample
>   /* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
>   enum {
>   	PCS_SHADER_OFFSET = 2048,
> -	PCS_TBA_OFFSET = 4096,
> -	PCS_TMA_OFFSET = 8192,
> -	PCS_BO_SIZE = 12288,
> +	PCS_PEER_SHADER_OFFSET = 3072,
> +	PCS_CMD_SIZE = 4096,
> +	PCS_TMA_OFFSET = 4096,
> +	PCS_SECOND_TMA_OFFSET = 8192,
> +	PCS_TRAP_SIZE = 12288,
>   };
>   
>   struct hosttrap_samples {
> @@ -344,12 +347,19 @@ struct hosttrap_samples {
>   };
>   
>   _Static_assert(offsetof(struct hosttrap_samples, pc) == 8, "L2 handler PC array offset");
> -_Static_assert(PCS_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_BO_SIZE, "TMA size");
> +_Static_assert(PCS_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_SECOND_TMA_OFFSET, "first TMA size");
> +
> +_Static_assert(PCS_SECOND_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_TRAP_SIZE, "second TMA size");
>   
>   struct hosttrap_test {
> +	amdgpu_bo_handle trap_bo;
> +	amdgpu_va_handle trap_va;
> +	uint64_t trap_mc;
> +	void *trap_cpu;
>   	struct amdgpu_userq queue;
>   	amdgpu_device_handle peer;
> -	uint32_t id, peer_id;
> +	uint32_t id, sibling_id, peer_id;
> +	size_t handler_size;
>   	bool queue_ready, installed, pmc_owned, pmc_enabled, pmc_queue_ready;
>   	struct amdgpu_userq pmc_queue;
>   };
> @@ -363,34 +373,64 @@ static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
>   	amdgpu_userq_cmd_submit(dev, q);
>   }
>   
> -static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgpu_ip_block_version *ip,
> -				    struct hosttrap_test *t, const char *mcpu, unsigned int version)
> +static void check_sample_progress(amdgpu_device_handle dev, struct amdgpu_userq *q,
> +				  const volatile struct hosttrap_samples *samples,
> +				  const char *phase)
> +{
> +	uint32_t before = samples->count;
> +	struct timespec start;
> +
> +	igt_gettime(&start);
> +	do {
> +		submit_pcs_work(dev, q);
> +	} while (samples->count == before && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
> +	igt_assert_f(samples->count > before, "No new host-trap PC %s (count %u)\n", phase, before);
> +}
> +
> +static void install_hosttrap(amdgpu_device_handle dev, struct hosttrap_test *t,
> +			     unsigned int tma_offset)
>   {
> -	struct amdgpu_userq *q = &t->queue;
>   	union drm_amdgpu_vm trap = { .in.op = AMDGPU_VM_OP_SET_L2_TRAP };
> -	struct amdgpu_cmd_base *cmd;
> -	size_t shader_size, handler_size;
>   
> -	amdgpu_userq_init(dev, q, ip, AMD_IP_COMPUTE, PCS_BO_SIZE);
> -	t->queue_ready = true;
> -	amdgpu_userq_cmd_begin(q);
> -	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsWorkloadIsa,
> -					   (uint8_t *)q->cmd_ptr + PCS_SHADER_OFFSET,
> -					   PCS_TBA_OFFSET - PCS_SHADER_OFFSET, &shader_size), 0);
> -	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsHostTrapIsa,
> -					   (uint8_t *)q->cmd_ptr + PCS_TBA_OFFSET,
> -					   PCS_TMA_OFFSET - PCS_TBA_OFFSET, &handler_size), 0);
> -	trap.in.l2trap.tba_va = q->cmd_mc + PCS_TBA_OFFSET;
> -	trap.in.l2trap.tba_sz = handler_size;
> -	trap.in.l2trap.tma_va = q->cmd_mc + PCS_TMA_OFFSET;
> +	trap.in.l2trap.tba_va = t->trap_mc;
> +	trap.in.l2trap.tba_sz = t->handler_size;
> +	trap.in.l2trap.tma_va = t->trap_mc + tma_offset;
>   	trap.in.l2trap.tma_sz = sizeof(struct hosttrap_samples);
>   	igt_assert_eq(drmIoctl(amdgpu_device_get_fd(dev), DRM_IOCTL_AMDGPU_VM, &trap), 0);
>   	t->installed = true;
> +}
>   
> +static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgpu_ip_block_version *ip,
> +				    struct hosttrap_test *t, const char *mcpu, uint32_t gc,
> +				    size_t shader_offset)
> +{
> +	struct amdgpu_userq *q = &t->queue;
> +	struct amdgpu_cmd_base *cmd;
> +	size_t shader_size;
> +	unsigned int version = gc >> 16;
> +
> +	/* Navi31 applies the SA0 trap workaround when it creates the queue. */
> +	igt_assert_eq(amdgpu_bo_alloc_and_map_raw(dev, PCS_TRAP_SIZE, 4096, AMDGPU_GEM_DOMAIN_GTT,
> +						  AMDGPU_GEM_CREATE_VM_ALWAYS_VALID, AMDGPU_VM_MTYPE_UC,
> +						  &t->trap_bo, &t->trap_cpu, &t->trap_mc, &t->trap_va), 0);
> +	memset(t->trap_cpu, 0, PCS_TRAP_SIZE);
> +	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsHostTrapIsa, t->trap_cpu, PCS_TMA_OFFSET,
> +					   &t->handler_size), 0);
> +	install_hosttrap(dev, t, PCS_TMA_OFFSET);
> +
> +	amdgpu_userq_init(dev, q, ip, AMD_IP_COMPUTE, PCS_CMD_SIZE);
> +	t->queue_ready = true;
> +	amdgpu_userq_cmd_begin(q);
> +	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsWorkloadIsa,
> +					   (uint8_t *)q->cmd_ptr + shader_offset,
> +					   PCS_CMD_SIZE - shader_offset, &shader_size), 0);
>   	cmd = q->base_cmd;
>   	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, version);
> -	amdgpu_dispatch_write_cumask(cmd, version);
> -	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + PCS_SHADER_OFFSET, version,
> +	if (gc >= 0x0b0000 && gc <= 0x0b0003)
> +		amdgpu_dispatch_write_cumask_mask(cmd, version, 0xffff);
> +	else
> +		amdgpu_dispatch_write_cumask(cmd, version);
> +	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + shader_offset, version,
>   				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
>   	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
>   					(uint32_t[]){ 32, 1, 1 }, 3);
> @@ -398,17 +438,58 @@ static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgp
>   	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
>   	cmd->emit(cmd, 7 | (4 << 8)); /* CS_PARTIAL_FLUSH, event index 4 */
>   	cmd->emit_aligned(cmd, 7, GFX_COMPUTE_NOP);
> -	igt_assert(cmd->cdw * sizeof(uint32_t) <= PCS_SHADER_OFFSET);
> +	igt_assert(cmd->cdw * sizeof(uint32_t) <= shader_offset);
>   	return shader_size;
>   }
>   
> -static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
> -				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
> -				  bool with_pmc)
> +static void check_sample_pcs(const volatile struct hosttrap_samples *samples,
> +			     uint64_t shader, size_t shader_size)
> +{
> +	uint32_t count = samples->count;
> +
> +	igt_assert_f(count, "No host-trap PC recorded for shader at %#" PRIx64 "\n", shader);
> +	igt_info("Host traps=%u, first PC=%#" PRIx64 ", shader=[%#" PRIx64 ", %#" PRIx64 ")\n",
> +		 count, samples->pc[0], shader, shader + shader_size);
> +	for (uint32_t i = 0; i < count && i < ARRAY_SIZE(samples->pc); i++) {
> +		uint64_t pc = samples->pc[i];
> +
> +		igt_assert_f(pc >= shader && pc < shader + shader_size && !(pc & 3),
> +			     "Sample %u has PC %#" PRIx64 " outside the shader instructions\n", i, pc);
> +	}
> +}
> +
> +enum hosttrap_case {
> +	HOSTTRAP_SAMPLES,
> +	HOSTTRAP_WITH_PMC,
> +	HOSTTRAP_REPLACE_TMA,
> +};
> +
> +static const struct amdgpu_ip_block_version *
> +hosttrap_compute_ip(amdgpu_device_handle dev, uint32_t major, uint32_t minor,
> +		    char mcpu[32], uint32_t *gc)
>   {
>   	struct drm_amdgpu_info_hw_ip gfx;
>   	struct amdgpu_gpu_info gpu;
>   	const struct amdgpu_ip_block_version *ip;
> +
> +	igt_assert_eq(amdgpu_query_hw_ip_info(dev, AMD_IP_COMPUTE, 0, &gfx), 0);
> +	*gc = gfx.ip_discovery_version; /* major:minor:revision, eight bits each */
> +	igt_require_f((*gc >> 16) == 11 || (*gc >> 8) == 0x0c00,
> +		      "Host-trap test shader supports GFX11 and GFX12.0\n");
> +	igt_assert_eq(amdgpu_query_gpu_info(dev, &gpu), 0);
> +	igt_assert_eq(setup_amdgpu_ip_blocks(major, minor, &gpu, dev), 0);
> +	ip = amdgpu_userq_ip_require(dev, AMD_IP_COMPUTE);
> +	igt_require(ip);
> +	igt_require_f(amdgpu_llvm_asm_init() == 0, "LLVM assembler unavailable\n");
> +	amdgpu_format_mcpu(*gc >> 16, (*gc >> 8) & 0xff, *gc & 0xff, mcpu, 32);
> +	return ip;
> +}
> +
> +static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
> +				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
> +				  enum hosttrap_case scenario)
> +{
> +	const struct amdgpu_ip_block_version *ip;
>   	struct amdgpu_userq *q = &t->queue;
>   	const volatile struct hosttrap_samples *samples;
>   	struct timespec start;
> @@ -418,25 +499,14 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
>   	uint32_t count, gc;
>   	int ret;
>   
> -	igt_assert_eq(amdgpu_query_hw_ip_info(dev, AMD_IP_COMPUTE, 0, &gfx), 0);
> -	gc = gfx.ip_discovery_version; /* major:minor:revision, eight bits each */
> -	igt_require_f((gc >> 16) == 11 || (gc >> 8) == 0x0c00,
> -		      "Host-trap test shader supports GFX11 and GFX12.0\n");
> -	igt_assert_eq(amdgpu_query_gpu_info(dev, &gpu), 0);
> -	igt_assert_eq(setup_amdgpu_ip_blocks(major, minor, &gpu, dev), 0);
> -	ip = amdgpu_userq_ip_require(dev, AMD_IP_COMPUTE);
> -	igt_require(ip);
> -	igt_require_f(amdgpu_llvm_asm_init() == 0, "LLVM assembler unavailable\n");
> -	amdgpu_format_mcpu(gc >> 16, (gc >> 8) & 0xff, gc & 0xff, mcpu, sizeof(mcpu));
> +	ip = hosttrap_compute_ip(dev, major, minor, mcpu, &gc);
>   
>   	info.interval = info.interval_min;
>   	ret = amdgpu_pc_sampling_create(dev, &info, &t->id);
>   	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
>   	igt_assert_eq(ret, 0);
> -	t->peer = open_client(fd);
> -	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
>   
> -	if (with_pmc) {
> +	if (scenario == HOSTTRAP_WITH_PMC) {
>   		ret = amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RESERVE);
>   		igt_require_f(ret != -EOPNOTSUPP && ret != -EPERM, "PMC reservation unavailable\n");
>   		igt_assert_eq(ret, 0);
> @@ -449,40 +519,54 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
>   		t->pmc_queue_ready = true;
>   		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
>   	}
> -	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc >> 16);
> +	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc, PCS_SHADER_OFFSET);
>   	shader = q->cmd_mc + PCS_SHADER_OFFSET;
> -	samples = (const void *)((uint8_t *)q->cmd_ptr + PCS_TMA_OFFSET);
> +	samples = (const void *)((uint8_t *)t->trap_cpu + PCS_TMA_OFFSET);
>   	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->id), 0);
> -	igt_gettime(&start);
> -	do {
> -		submit_pcs_work(dev, q);
> -	} while (!samples->count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
> -	if (with_pmc) {
> -		igt_assert_f(samples->count, "No PC samples while PMC is enabled\n");
> +	check_sample_progress(dev, q, samples, "after START");
> +	if (scenario == HOSTTRAP_REPLACE_TMA) {
> +		const volatile struct hosttrap_samples *second =
> +			(const void *)((uint8_t *)t->trap_cpu + PCS_SECOND_TMA_OFFSET);
> +
> +		/* Every dispatch is fenced. Both buffers stay mapped for the entire session. */
> +		count = samples->count;
> +		igt_assert_eq_u32(second->count, 0);
> +		install_hosttrap(dev, t, PCS_SECOND_TMA_OFFSET);
> +		check_sample_progress(dev, q, second, "after installing the second TMA");
> +		igt_assert_eq_u32(samples->count, count);
> +		check_sample_pcs(second, shader, shader_size);
> +
> +		count = second->count;
> +		install_hosttrap(dev, t, PCS_TMA_OFFSET);
> +		check_sample_progress(dev, q, samples, "after restoring the first TMA");
> +		igt_assert_eq_u32(second->count, count);
> +		check_sample_pcs(samples, shader, shader_size);
> +		igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
> +		return;
> +	}
> +	t->peer = open_client(fd);
> +	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
> +	if (scenario == HOSTTRAP_WITH_PMC) {
>   		for (unsigned int enable = 0; enable <= 1; enable++) {
>   			igt_assert_eq(amdgpu_profiler_set_pmc(dev, enable), 0);
>   			igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), enable);
> -			count = samples->count;
> -			igt_gettime(&start);
> -			do {
> -				submit_pcs_work(dev, q);
> -			} while (samples->count == count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
> -			igt_assert_f(samples->count > count, "PMC toggle stopped PC sampling\n");
> +			check_sample_progress(dev, q, samples, "after PMC toggle");
>   		}
>   	}
>   	igt_assert_eq(amdgpu_pc_sampling_start(t->peer, t->peer_id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &t->sibling_id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->sibling_id), 0);
> +	/* Check each STOP before a later START can set the file's trap flag again. */
>   	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
> +	check_sample_progress(dev, q, samples, "after stopping one of two sessions on the file");
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), -EALREADY);
> +	check_sample_progress(dev, q, samples, "after duplicate STOP");
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->sibling_id), -EALREADY);
> +	check_sample_progress(dev, q, samples, "after duplicate START");
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->sibling_id), 0);
>   
>   	count = samples->count;
> -	igt_assert_f(count, "No host-trap PC recorded for shader at %#" PRIx64 "\n", shader);
> -	igt_info("Host traps=%u, first PC=%#" PRIx64 ", shader=[%#" PRIx64 ", %#" PRIx64 ")\n",
> -		 count, samples->pc[0], shader, shader + shader_size);
> -	for (uint32_t i = 0; i < count && i < ARRAY_SIZE(samples->pc); i++) {
> -		uint64_t pc = samples->pc[i];
> -
> -		igt_assert_f(pc >= shader && pc < shader + shader_size && !(pc & 3),
> -			     "Sample %u has PC %#" PRIx64 " outside the shader instructions\n", i, pc);
> -	}
> +	check_sample_pcs(samples, shader, shader_size);
>   
>   	/* Keep dispatching across multiple 16-slot sweeps at the GFX12.0 minimum interval. */
>   	igt_gettime(&start);
> @@ -491,7 +575,7 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
>   	} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
>   	igt_assert_eq_u32(samples->count, count);
>   	igt_assert_eq(amdgpu_pc_sampling_stop(t->peer, t->peer_id), 0);
> -	if (with_pmc)
> +	if (scenario == HOSTTRAP_WITH_PMC)
>   		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
>   }
>   
> @@ -508,6 +592,8 @@ static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_t
>   		igt_assert_eq(amdgpu_pc_sampling_destroy(t->peer, t->peer_id), 0);
>   	if (t->peer)
>   		amdgpu_device_deinitialize(t->peer);
> +	if (t->sibling_id)
> +		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t->sibling_id), 0);
>   	if (t->id)
>   		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t->id), 0);
>   	if (t->installed) {
> @@ -517,16 +603,72 @@ static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_t
>   	}
>   	if (t->queue_ready)
>   		amdgpu_userq_fini(dev, &t->queue);
> +	if (t->trap_bo)
> +		amdgpu_bo_unmap_and_free(t->trap_bo, t->trap_va, t->trap_mc, PCS_TRAP_SIZE);
>   	*t = (struct hosttrap_test){};
>   }
>   
> +static void test_hosttrap_gpuvm_isolation(amdgpu_device_handle dev[2], uint32_t major,
> +					  uint32_t minor, struct drm_amdgpu_pcs_sample_info info,
> +					  struct hosttrap_test t[2])
> +{
> +	const struct amdgpu_ip_block_version *ip;
> +	const volatile struct hosttrap_samples *samples[2];
> +	const size_t offset[] = { PCS_SHADER_OFFSET, PCS_PEER_SHADER_OFFSET };
> +	size_t size[2];
> +	char mcpu[32];
> +	uint32_t gc;
> +	int ret;
> +
> +	ip = hosttrap_compute_ip(dev[0], major, minor, mcpu, &gc);
> +	info.interval = info.interval_min;
> +	for (int i = 0; i < 2; i++) {
> +		ret = amdgpu_pc_sampling_create(dev[i], &info, &t[i].id);
> +		igt_require_f(ret != -EEXIST, "Another client selected a different interval\n");
> +		igt_assert_eq(ret, 0);
> +		/* One START before its first queue, the other with a live queue. */
> +		if (!i)
> +			igt_assert_eq(amdgpu_pc_sampling_start(dev[i], t[i].id), 0);
> +		size[i] = prepare_hosttrap_work(dev[i], ip, &t[i], mcpu, gc, offset[i]);
> +		samples[i] = (const void *)((uint8_t *)t[i].trap_cpu + PCS_TMA_OFFSET);
> +	}
> +
> +	for (int active = 0; active < 2; active++) {
> +		int idle = 1 - active;
> +		uint32_t before = samples[idle]->count;
> +		struct timespec start;
> +
> +		if (active)
> +			igt_assert_eq(amdgpu_pc_sampling_start(dev[active], t[active].id), 0);
> +		check_sample_progress(dev[active], &t[active].queue, samples[active], "on active GPUVM");
> +		igt_gettime(&start);
> +		do {
> +			submit_pcs_work(dev[idle], &t[idle].queue);
> +		} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
> +		igt_assert_eq_u32(samples[idle]->count, before);
> +		igt_assert_eq(amdgpu_pc_sampling_stop(dev[active], t[active].id), 0);
> +		check_sample_pcs(samples[active], t[active].queue.cmd_mc + offset[active],
> +				 size[active]);
> +	}
> +
> +	for (int i = 0; i < 2; i++)
> +		igt_assert_eq(amdgpu_pc_sampling_start(dev[i], t[i].id), 0);
> +	for (int i = 0; i < 2; i++)
> +		check_sample_progress(dev[i], &t[i].queue, samples[i], "with both GPUVMs sampling");
> +	for (int i = 0; i < 2; i++) {
> +		igt_assert_eq(amdgpu_pc_sampling_stop(dev[i], t[i].id), 0);
> +		check_sample_pcs(samples[i], t[i].queue.cmd_mc + offset[i], size[i]);
> +	}
> +}
> +
>   int igt_main()
>   {
>   	struct drm_amdgpu_pcs_sample_info *formats, *hosttrap = NULL;
>   	amdgpu_device_handle dev, peer;
>   	uint32_t count, returned, version, major, minor;
>   	int fd, ret;
> -	static struct hosttrap_test samples;
> +	static struct hosttrap_test samples, isolated[2];
> +	static amdgpu_device_handle clients[2];
>   
>   	igt_fixture() {
>   		fd = drm_open_driver_render(DRIVER_AMDGPU);
> @@ -648,7 +790,33 @@ int igt_main()
>   	igt_describe("Check sampled PCs against a running shader and stop recording while a peer samples.");
>   	igt_subtest("hosttrap-samples") {
>   		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> -		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, false);
> +		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, HOSTTRAP_SAMPLES);
> +	}
> +	igt_fixture() {
> +		cleanup_hosttrap(fd, dev, &samples);
> +	}
> +	igt_describe("Switch sampling between two live GPUVMs and check that only the active TMA receives PCs.");
> +	igt_subtest("hosttrap-gpuvm-isolation") {
> +		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> +		for (int i = 0; i < 2; i++)
> +			clients[i] = open_client(fd);
> +		test_hosttrap_gpuvm_isolation(clients, major, minor, *hosttrap, isolated);
> +	}
> +	igt_fixture() {
> +		for (int i = 0; i < 2; i++) {
[JZ] Not all ASIC support both methods. Need check based on query return 
info.
> +			if (!clients[i])
> +				continue;
> +			if (isolated[i].id)
> +				amdgpu_pc_sampling_stop(clients[i], isolated[i].id);
> +			cleanup_hosttrap(amdgpu_device_get_fd(clients[i]), clients[i], &isolated[i]);
> +			amdgpu_device_deinitialize(clients[i]);
> +			clients[i] = NULL;
> +		}
> +	}
> +	igt_describe("Redirect host-trap samples between two TMAs on the same live session and queue.");
> +	igt_subtest("hosttrap-replace-tma") {
> +		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> +		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, HOSTTRAP_REPLACE_TMA);
>   	}
>   	igt_fixture() {
>   		cleanup_hosttrap(fd, dev, &samples);
> @@ -656,7 +824,7 @@ int igt_main()
>   	igt_describe("Keep collecting valid host-trap PCs across PMC enable/disable, without changing the PMC gate on PCS stop.");
>   	igt_subtest("pmc-hosttrap-samples") {
>   		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> -		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, true);
> +		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, HOSTTRAP_WITH_PMC);
>   	}
>   	igt_fixture() {
>   		cleanup_hosttrap(fd, dev, &samples);

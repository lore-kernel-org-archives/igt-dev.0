Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F28D606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=waHuyJMq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DB5F10E7C3;
	Wed, 16 Dec 2026 08:07:55 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012033.outbound.protection.outlook.com [40.107.209.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FD8E10E1DA
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:27:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXvWcSPbDjVJdcb64qqPnNg2Xx3PcvXoRc6P6yxoTNj3zUeOkdqz/mTdXv88KEDaX1fMW4FSFUOe0l0/IK801p/61oLIv3RTehxRTp03Pee0m9Goj/2ncualUPgYXmAlFfmVM3ZYPkc0xDoIdyNZ1+ISTaXsYyTrn2ZAAbFUc3+eSjl226AKHS9mmKvCaSToUIigsGeAbGsNlD6qHWqJmJdA13liSkCdibQbSjsdi6ZD5/BVQf7WGg7aWenPS9hf57DCsv3dJd1/Vg5fYyd2f/kkIGVRuLfayCAEi+jnZMnyntSUj62yjCmEiKDe3ExmkWxCn2i+fxKZqnhLkHGYBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ts3Nn5ugkqXjGncAcaFB078esN9me1XyZqFbSaT2AKo=;
 b=j4I/Xv6/Q2CDvtWVdq9ApywW/NMxlW/+ynhf8hXXW3g9HyOUGfSjPRXHiAL2pQL5rJkH/5iLbHOs8UXdvc0Cr0ZxHjG+rkLIcodoIRr1OC6uguFcPntTJw66YAb2RzZlQwP1jIfcpB7DESnw/UiuQPa6fLxpRhS2i1pCNZEx2TOqzNmGxTqyBkQL+AfVbt79ukXFV52fNz44XltUR8ulVJe4si2Ry5Ral3OEOq8sHKhHAm+/jl4s48u9X1ZlEAK4pbZ60vx6YirXoJQwxUElNAGIBEr/oMC51Yk2oHU2yv+fn9CjyTXuIevxJEtelikBMMhaKv8c4gAo4vEYmZgAKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ts3Nn5ugkqXjGncAcaFB078esN9me1XyZqFbSaT2AKo=;
 b=waHuyJMqUsfYk5pu2WNqDSA6S2mhd+eKfMLd7JQWwO1D4FlbJsWghY1k/dzXJshiMJ3V8DXqPHQvs4xcRrLorwHy2DkQnAtY4gIoWOFNMKOBzazrqWAxkowZvBrYaMkgq/vceJSJsqNSrbz/2FTCePQLKondeChHhbFGOGQjvFw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN6PR12MB8567.namprd12.prod.outlook.com (2603:10b6:208:478::12)
 by SA3PR12MB7784.namprd12.prod.outlook.com (2603:10b6:806:317::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Tue, 15 Dec
 2026 19:27:19 +0000
Received: from MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146]) by MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 19:27:19 +0000
Content-Type: multipart/alternative;
 boundary="------------Dto6kHhWnpAR4O9ssRJfEC0o"
Message-ID: <64e0fc20-d95a-4efa-8caa-2547fd0cd111@amd.com>
Date: Tue, 15 Dec 2026 14:27:17 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 6/7] tests/amdgpu: cover PCS control, recovery and
 PMC coexistence
To: Jesse Zhang <Jesse.Zhang@amd.com>, igt-dev@lists.freedesktop.org
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>, James.Zhu@amd.com
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
 <20261214092029.1179937-6-Jesse.Zhang@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <20261214092029.1179937-6-Jesse.Zhang@amd.com>
X-ClientProxiedBy: YQ1P288CA0009.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::17) To MN6PR12MB8567.namprd12.prod.outlook.com
 (2603:10b6:208:478::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN6PR12MB8567:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: aa0e80fa-f206-4477-cd81-08df5ae16f1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|261009221227099003|6133799003|8096899003|18002099003|22082099003|261028144727099003|261026121527099003|261021133027099003|261026135527099003|261026130827099003|261102123227099003|261022075727099003|261021123027099003|261026140227099003|261022113327099003|261021121427099003|261022115727099003|261022105027099003|261021130227099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: H8GoFo4TFWnQ2SM2vo71Ub6qtofBqRub/j5b4Sf+cJ4vkI+aJfCCo3ohsp5MHhsBYtM8WeqeafXIpNTeX48NBbg+r8QvLXDA0AuJP9yiPfVhRzhQ2ChkGQxyDEryjLoijQzbvLiqSwap7GzR/DHsGp4ERILTeFOiD99Li32dT0eTPrfSfrKrOV4/h0oJVUdUHKYlOp6hYQbzU6CAKQuFKm1YbRYkStgzORi+x5DpnKRzs+A/JoCPSB4oxupnfMpDDtuaWgfcZPqpiGK0hddv8f86G/ftnZAdqSNHPO5l/qrveEp01pQE1Evz7Z7Sv+c38B/VDJGoMiXVeOhDq4MZPZ7aj7re8T/UeDYWGZZx1ezUOoGY853lPmvqloyo0Q0YCVgzEAz/b2W/q7s1ilMIwTq1QhQpkWJU7jI/vXOPu+bqDxzrbrR/qjg1Pdj8PSoUHqczGniQY90nAE+7ntCEeUr6QADTcRt7Ugr+zwJ5TeIZIgUviYFqAZPc2GKev28zF5FthAUYTfLdpYAKFY3DxAbJUwhsxFO+8rL3dCpHJGzmOccLzW61qYzeajnJF49vxp/oJoC2ufFmBBYfk0JVQDmisVyoNzSmwCdbibB9ta2I+hqxbJoL4IQ0FQeQucJOZnoxdBrrSuqEXPHZ1TFiJ5eDJbVxssGNIWhwrTMcD7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8567.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(6133799003)(8096899003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261021133027099003)(261026135527099003)(261026130827099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022115727099003)(261022105027099003)(261021130227099003)(261021135927099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXdsSWIwU2U4bnVqYnFOMTdMaEtOTEMrVThqcmEydXM3ZVBrYVBKemtkdTJa?=
 =?utf-8?B?YlNMY1dEZUpwNWdHaElVYUY3OXNYMkFkUDRRWmIwSUpHcFNrVmZoOUYzTHM2?=
 =?utf-8?B?dmMrVWRrRFliaTN2Tm80K3UrZmxVbG56RGljQjk5bXdoTGFNYk9zZ25KdGRO?=
 =?utf-8?B?OFpna1E5LzhoTHVkQmJVeDlqaTgxVkVhMnovQmVWWGxjY09DZUJXd2ZleHVK?=
 =?utf-8?B?WUVkUElBbXVYbzZnNCtzMTZEb2laMmc3OW5GZEhicERZM3lmbXlzR1psMDB6?=
 =?utf-8?B?QXI1K0VxbzROMDYxYWxHeGltbUV1bnBlNGlLSlBXeitOU2k4L2Z3ejE4ZmY2?=
 =?utf-8?B?ODdhUnA1UE9KOFBQYmxyNDVTQjU4M0x2Qnhkbm9GYUtDdjljenRIRjV2M0Ez?=
 =?utf-8?B?ZTE4WWM5RG45c2xkQXMzVFRvWnFQNUpwYVlXSGtmNDFaQWsweFk0MFVpM0Ez?=
 =?utf-8?B?ZkxUS0s2Z2xROUJkKzJYbnVLdko4UG12SjdpNElKWVNLbmNsUkdRMW15Mm5v?=
 =?utf-8?B?dEgrakowRTZUd3NhUUo1aHBxQ2E0Q3Z6SzVLV01iK2NraFI4elpKalBXekhi?=
 =?utf-8?B?a0xLUHYxQU42THorcTFnMnFlSFpmQjhaS0FrY09HSFJHTHUraFdkWndtclI4?=
 =?utf-8?B?VFp5UWFmNkVUSUhCWGc3ZVk2SFZxNEdGZVl0M2FjenVQY2E2RlNZeit4UlIv?=
 =?utf-8?B?Q2pzZmQ0cVhISEwyV1VZNUxDRmF5M2UvUExlRVhkbkgzcjh1YXRXY3U5MFBE?=
 =?utf-8?B?dzUzdzUyb2dXbE9SRFZydUk1R0lZV1czd2p5V1BxSEp3aG81Y2xoUzZZQ09M?=
 =?utf-8?B?cjNjRkc5U1QwNW1WRnA4U0hON3ErWFJpMUg1SjVtVCtSUTNMOXFFOU92Vldz?=
 =?utf-8?B?ZWUrTWJ2VzZvSUZFUVhvZys1MTJKNEVydzhyU3BjOVdFYmUwVTJHMFpydXdZ?=
 =?utf-8?B?WFJDazlJWVgrMlhlZHVqeWxFb2xMdDdvVi9uYkcxclRNL2ZCQXdRb2I5NHJv?=
 =?utf-8?B?VmpxNFZnZ1Z0SnBzTitQMUxCUE9mUk1GSS95b3VXYUQyM0pLaXR5N21HOXRx?=
 =?utf-8?B?bytOaWxuOVgxU1hpb2l1Yks0cE96Zzd3b2l3QStqbG9rMGJsTUV3WVBBVVp3?=
 =?utf-8?B?QkZpaERxcEhEZmg4VGdIYytYR2lpM1dYcWFtSUdCdXJXYUtJK25IWXYwRzBi?=
 =?utf-8?B?R3VKUE5KVVJaeWNqVzZkSVFLSnEwV3J3NG8wdGxodUpxVXZ2aHp5aXlLOVVx?=
 =?utf-8?B?TDRNdVhmTUthbGQ4emRlTTkwNEtMWXcrUGp4ZVZUbjZxcm91WXM4SkpvN0VH?=
 =?utf-8?B?bjNjd29PSGRzdHdtZmF5enVoRm5LSVlpblRLem80VkxSMk1zeUlidWh2QmlZ?=
 =?utf-8?B?eXRNYkdRd3VoVkM3SnZrWjhWV0lZNmpCWjA2emlCNjN4SFBPbnp2aHROK1Ix?=
 =?utf-8?B?TmlKM2VINVRkMkJNWG5VNHF3ZUk5anVEVktvUFNyd0xuQTdNcFVIYXVINU9W?=
 =?utf-8?B?Qml4TWlLdmRwdXJ6c3NsS2JRSlZ0TFo4QUQ4UEpqaEdGTEVJZTZDS1RIaFc5?=
 =?utf-8?B?cDVhMnhQUUllT1hna1IyOVR3ak1HZTFTa3VZMStDTGpMcTNxbko0QXFNeitK?=
 =?utf-8?B?SVA5VkNlNlVVM0JHUGVIMnZMdkVGYnpiYmMwOXpTdFRtdy96UlB4UTgrR0FN?=
 =?utf-8?B?RGpScFpzVkhraFNSb2YzenJQeWZYYVVIQ01jZFJWQ3VucGlvY3M0S1IrOWN4?=
 =?utf-8?B?eEpFSWV0blpKNGlxWnNQUkdaazRBd1JBMThKNmUvQi9BWldybVovL3pwYmdV?=
 =?utf-8?B?QzlLb3NuMVRJRVdQdjk2Rmh4VjBQZ01hdWNCYjJYU0xjZlo4QU9HMXNwYTFq?=
 =?utf-8?B?MkIzZTFNWTd2cjR3VU1CdVdpMkFheWVDbklKU3NvVS9weTIzS2d0S3BraVhz?=
 =?utf-8?B?WkVWeWJvbUJ5VHZOY3JhdHBNT0dKWmxHdlZIUDd2N2V2bnRuRFNSZW5jV21p?=
 =?utf-8?B?WVg0bHhxanJCclN1aVl2TWNtUU1hTkJ3cGt4bktwazN3Q0pEaXI5ZmlDUFAr?=
 =?utf-8?B?YnVGcW5TWDdCZ0dPUnpKeE1OeksxNDJ2VmRiYkFJWndUQm14L1ZSdGVNR2Jz?=
 =?utf-8?B?am1uQnNOSjc2aG5uL1d2ak95VTcxSzl6ZTlEWVVXd0R5OU1aUkxpOWUydHFY?=
 =?utf-8?B?T3Ayd2VyTzZKbWNKTUtYVlJFQldDVTFsaXRJa3I2N2FHbVgzZVlTMHhJNHJC?=
 =?utf-8?B?dlB5YVdseHlnM2hRMW9MSXdqMlpiTnZxaFF2QVR2OVREeGZ1QWxXdzJ1eWhB?=
 =?utf-8?Q?sL9UuS8CKaplLRqy4u?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa0e80fa-f206-4477-cd81-08df5ae16f1e
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8567.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:27:19.0227 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SJtNdZwmiTWiVMFHdr9Ag7eduHZAe3eq+iYZ1w/mH2x6cbkvOB5r62ePOWYKpP3v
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------Dto6kHhWnpAR4O9ssRJfEC0o
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 2026-12-14 04:19, Jesse Zhang wrote:
> Validate interval bounds, format contention and primary-node access.
> Check that suspend and reset stop sessions but preserve restartable
> trace IDs, and that PMC toggles preserve host-trap sampling.
[JZ] PCSand PMC are independent profiling methods and should be kept 
separate
>
> Cc: James Zhu<James.Zhu@amd.com>
> Cc: Vitaly Prosyak<vitaly.prosyak@amd.com>
> Cc: Alex Deucher<alexander.deucher@amd.com>
> Cc: Christian Koenig<christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang<Jesse.Zhang@amd.com>
> ---
>   tests/amdgpu/amd_pcs.c | 304 ++++++++++++++++++++++++++++++++++++++---
>   1 file changed, 288 insertions(+), 16 deletions(-)
>
> diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
> index 421dcc5a9..dc01abb5f 100644
> --- a/tests/amdgpu/amd_pcs.c
> +++ b/tests/amdgpu/amd_pcs.c
> @@ -5,8 +5,11 @@
>   
>   #include <amdgpu_drm.h>
>   #include <amdgpu.h>
> +#include <pthread.h>
>   
>   #include "igt.h"
> +#include "igt_debugfs.h"
> +#include "lib/amdgpu/amd_pmc.h"
>   #include "lib/amdgpu/amd_PM4.h"
>   #include "lib/amdgpu/amd_registers.h"
>   #include "lib/amdgpu/amd_userq.h"
> @@ -168,6 +171,164 @@ static void test_close_active_session(int fd, amdgpu_device_handle observer,
>   	igt_assert_eq(amdgpu_pc_sampling_destroy(observer, id), 0);
>   }
>   
> +static struct drm_amdgpu_pcs_sample_info require_method(struct drm_amdgpu_pcs_sample_info *formats,
> +						     uint32_t count, uint32_t method)
> +{
> +	for (uint32_t i = 0; i < count; i++)
> +		if (formats[i].method == method)
> +			return formats[i];
> +	igt_skip("PC sampling method %u unavailable\n", method);
> +	return (struct drm_amdgpu_pcs_sample_info){};
> +}
> +
> +struct pcs_create_request {
> +	amdgpu_device_handle dev;
> +	struct drm_amdgpu_pcs_sample_info info;
> +	uint32_t id;
> +	int ret;
> +	pthread_barrier_t *barrier;
> +};
> +
> +static void *create_at_barrier(void *arg)
> +{
> +	struct pcs_create_request *r = arg;
> +
> +	pthread_barrier_wait(r->barrier);
> +	r->ret = amdgpu_pc_sampling_create(r->dev, &r->info, &r->id);
> +	return NULL;
> +}
> +
> +static void test_contended_format(int fd, amdgpu_device_handle observer,
> +				  struct drm_amdgpu_pcs_sample_info info, uint32_t capacity)
> +{
> +	struct drm_amdgpu_pcs_sample_info *current;
> +	bool in_use = false;
> +	uint32_t count;
> +
> +	igt_require(info.interval_min <= info.interval_max / 2);
> +	current = calloc(capacity, sizeof(*current));
> +	igt_assert(current);
> +	count = current_formats(observer, current, capacity);
> +	for (uint32_t i = 0; i < count; i++)
> +		if (current[i].method == info.method && current[i].interval)
> +			in_use = true;
> +	free(current);
> +	igt_require_f(!in_use, "Sampling method already in use\n");
> +
> +	igt_fork(child, 1) {
> +		pthread_barrier_t barrier;
> +		struct pcs_create_request a = { .dev = open_client(fd), .barrier = &barrier };
> +		struct pcs_create_request b = { .dev = open_client(fd), .barrier = &barrier };
> +
> +		igt_assert_eq(pthread_barrier_init(&barrier, NULL, 2), 0);
> +		for (unsigned int i = 0; i < 32; i++) {
> +			struct pcs_create_request *winner, *loser;
> +			uint64_t other;
> +			pthread_t thread;
> +
> +			a.info = b.info = info;
> +			a.info.interval = info.interval_min;
> +			b.info.interval = info.interval_min * 2;
> +			igt_assert_eq(pthread_create(&thread, NULL, create_at_barrier, &b), 0);
> +			create_at_barrier(&a);
> +			igt_assert_eq(pthread_join(thread, NULL), 0);
> +			igt_assert_f((!a.ret && b.ret == -EEXIST) || (!b.ret && a.ret == -EEXIST),
> +				     "Round %u: CREATE returned %d and %d\n", i, a.ret, b.ret);
> +			winner = a.ret ? &b : &a;
> +			loser = a.ret ? &a : &b;
> +			other = a.ret ? info.interval_min : info.interval_min * 2;
> +			igt_assert_eq_u64(loser->info.interval, winner->info.interval);
> +			igt_assert_eq_u32(loser->info.method, info.method);
> +			igt_assert_eq_u32(loser->info.type, info.type);
> +			igt_assert_eq(amdgpu_pc_sampling_create(loser->dev, &loser->info, &loser->id), 0);
> +			igt_assert_neq_u32(loser->id, winner->id);
> +			igt_assert_eq(amdgpu_pc_sampling_destroy(winner->dev, winner->id), 0);
> +			winner->info.interval = other;
> +			igt_assert_eq(amdgpu_pc_sampling_create(winner->dev, &winner->info, &winner->id),
> +				      -EEXIST);
> +			igt_assert_eq(amdgpu_pc_sampling_destroy(loser->dev, loser->id), 0);
> +			winner->info.interval = other;
> +			igt_assert_eq(amdgpu_pc_sampling_create(winner->dev, &winner->info, &winner->id), 0);
> +			igt_assert_eq(amdgpu_pc_sampling_destroy(winner->dev, winner->id), 0);
> +		}
> +		igt_assert_eq(pthread_barrier_destroy(&barrier), 0);
> +		amdgpu_device_deinitialize(b.dev);
> +		amdgpu_device_deinitialize(a.dev);
> +	}
> +	igt_waitchildren();
> +}
> +
> +static void test_intervals(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info)
> +{
> +	uint64_t minimum = info.interval_min, maximum = info.interval_max;
> +	uint32_t id;
> +	int ret;
> +
> +	info.interval = 0;
> +	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
> +	info.interval = minimum - 1;
> +	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
> +	if (maximum != UINT64_MAX) {
> +		info.interval = maximum + 1;
> +		igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
> +	}
> +	if (info.flags & AMDGPU_PCS_FLAG_POWER_OF_2) {
> +		info.interval = minimum + 1;
> +		igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
> +	}
> +
> +	for (uint64_t interval = minimum; ; ) {
> +		info.interval = interval;
> +		ret = amdgpu_pc_sampling_create(dev, &info, &id);
> +		igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
> +		igt_assert_eq(ret, 0);
> +		igt_info("method %u: start/stop interval %" PRIu64 "\n", info.method, interval);
> +		igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
> +		igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), 0);
> +		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, id), 0);
> +		if (interval == maximum)
> +			break;
> +		interval = (info.flags & AMDGPU_PCS_FLAG_POWER_OF_2) && interval <= maximum / 2 ?
> +			interval * 2 : maximum;
> +	}
> +}
> +
> +static void test_recovery(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info,
> +			  bool suspend)
> +{
> +	uint32_t first, second;
> +	int recover = -1, ret;
> +	char buf[32];
> +
> +	if (!suspend) {
> +		recover = igt_debugfs_open(amdgpu_device_get_fd(dev), "amdgpu_gpu_recover", O_RDONLY);
> +		igt_require_f(recover >= 0, "GPU recovery debugfs unavailable\n");
> +	}
> +	info.interval = info.interval_min;
> +	ret = amdgpu_pc_sampling_create(dev, &info, &first);
> +	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
> +	igt_assert_eq(ret, 0);
> +	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &second), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, second), 0);
> +	if (suspend)
> +		igt_system_suspend_autoresume(SUSPEND_STATE_S3, SUSPEND_TEST_DEVICES);
> +	else {
> +		igt_assert(read(recover, buf, sizeof(buf)) > 0);
> +		close(recover);
> +	}
> +	/* UAPI: sessions survive, but recovery stops every started session. */
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, first), -EALREADY);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, second), -EALREADY);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), -EALREADY);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, second), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, first), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, second), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, first), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, second), 0);
> +}
> +
>   /* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
>   enum {
>   	PCS_SHADER_OFFSET = 2048,
> @@ -189,7 +350,8 @@ struct hosttrap_test {
>   	struct amdgpu_userq queue;
>   	amdgpu_device_handle peer;
>   	uint32_t id, peer_id;
> -	bool queue_ready, installed;
> +	bool queue_ready, installed, pmc_owned, pmc_enabled, pmc_queue_ready;
> +	struct amdgpu_userq pmc_queue;
>   };
>   
>   static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
> @@ -241,7 +403,8 @@ static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgp
>   }
>   
>   static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
> -				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t)
> +				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
> +				  bool with_pmc)
>   {
>   	struct drm_amdgpu_info_hw_ip gfx;
>   	struct amdgpu_gpu_info gpu;
> @@ -273,6 +436,19 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
>   	t->peer = open_client(fd);
>   	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
>   
> +	if (with_pmc) {
> +		ret = amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RESERVE);
> +		igt_require_f(ret != -EOPNOTSUPP && ret != -EPERM, "PMC reservation unavailable\n");
> +		igt_assert_eq(ret, 0);
> +		t->pmc_owned = true;
> +		ret = amdgpu_profiler_set_pmc(dev, 1);
> +		igt_require_f(ret != -EOPNOTSUPP, "PMC unavailable\n");
> +		igt_assert_eq(ret, 0);
> +		t->pmc_enabled = true;
> +		amdgpu_userq_init(dev, &t->pmc_queue, ip, AMD_IP_COMPUTE, 4096);
> +		t->pmc_queue_ready = true;
> +		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
> +	}
>   	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc >> 16);
>   	shader = q->cmd_mc + PCS_SHADER_OFFSET;
>   	samples = (const void *)((uint8_t *)q->cmd_ptr + PCS_TMA_OFFSET);
> @@ -281,6 +457,19 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
>   	do {
>   		submit_pcs_work(dev, q);
>   	} while (!samples->count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
> +	if (with_pmc) {
> +		igt_assert_f(samples->count, "No PC samples while PMC is enabled\n");
> +		for (unsigned int enable = 0; enable <= 1; enable++) {
> +			igt_assert_eq(amdgpu_profiler_set_pmc(dev, enable), 0);
> +			igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), enable);
> +			count = samples->count;
> +			igt_gettime(&start);
> +			do {
> +				submit_pcs_work(dev, q);
> +			} while (samples->count == count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
> +			igt_assert_f(samples->count > count, "PMC toggle stopped PC sampling\n");
> +		}
> +	}
>   	igt_assert_eq(amdgpu_pc_sampling_start(t->peer, t->peer_id), 0);
>   	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
>   
> @@ -302,6 +491,33 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
>   	} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
>   	igt_assert_eq_u32(samples->count, count);
>   	igt_assert_eq(amdgpu_pc_sampling_stop(t->peer, t->peer_id), 0);
> +	if (with_pmc)
> +		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
> +}
> +
> +static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_test *t)
> +{
> +	if (t->pmc_queue_ready)
> +		amdgpu_userq_fini(dev, &t->pmc_queue);
> +	if (t->pmc_owned) {
> +		if (t->pmc_enabled)
> +			igt_assert_eq(amdgpu_profiler_set_pmc(dev, 0), 0);
> +		igt_assert_eq(amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RELEASE), 0);
> +	}
> +	if (t->peer_id)
> +		igt_assert_eq(amdgpu_pc_sampling_destroy(t->peer, t->peer_id), 0);
> +	if (t->peer)
> +		amdgpu_device_deinitialize(t->peer);
> +	if (t->id)
> +		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t->id), 0);
> +	if (t->installed) {
> +		union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
> +
> +		igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &clear), 0);
> +	}
> +	if (t->queue_ready)
> +		amdgpu_userq_fini(dev, &t->queue);
> +	*t = (struct hosttrap_test){};
>   }
>   
>   int igt_main()
> @@ -319,7 +535,32 @@ int igt_main()
>   		igt_require(ret != -EINVAL && ret != -ENOTTY);
>   		igt_assert_eq(ret, 0);
>   		igt_require(version >= 2);
> +	}
> +
> +	igt_describe("An authenticated primary file cannot query per-partition PC sampling.");
> +	igt_subtest("primary-node-query") {
> +		struct drm_amdgpu_profiler_args args = { .op = AMDGPU_PROFILER_OP_VERSION };
> +		char *path = drmGetPrimaryDeviceNameFromFd(fd);
> +		int primary, probe, query;
> +
> +		igt_require_f(path, "No primary node for the render device\n");
> +		primary = open(path, O_RDWR | O_CLOEXEC);
> +		free(path);
> +		igt_require_f(primary >= 0, "Cannot open the corresponding primary node\n");
> +		/* VERSION reaches the same DRM_AUTH ioctl without checking the node type. */
> +		probe = drmCommandWriteRead(primary, DRM_AMDGPU_PROFILER, &args, sizeof(args));
> +		args = (struct drm_amdgpu_profiler_args) {
> +			.op = AMDGPU_PROFILER_OP_PCS,
> +			.pcs.op = AMDGPU_PCS_OP_QUERY_CAPABILITIES,
> +		};
> +		query = drmCommandWriteRead(primary, DRM_AMDGPU_PROFILER, &args, sizeof(args));
> +		close(primary);
> +		igt_require_f(probe != -EACCES, "Primary file lacks DRM authentication\n");
> +		igt_assert_eq(probe, 0);
> +		igt_assert_eq(query, -EACCES);
> +	}
>   
> +	igt_fixture() {
>   		ret = amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, AMDGPU_PCS_QUERY_TYPE_FULL,
>   							    &count, NULL);
>   		igt_require_f(ret != -EOPNOTSUPP && ret != -ENODEV, "PC sampling unavailable\n");
> @@ -371,26 +612,57 @@ int igt_main()
>   		test_close_active_session(fd, dev, *hosttrap, formats, count);
>   	}
>   
> +	for (unsigned int i = 0; i < 2; i++) {
> +		uint32_t id = i ? AMDGPU_PCS_METHOD_STOCHASTIC : AMDGPU_PCS_METHOD_HOSTTRAP;
> +		const char *method = i ? "stochastic" : "hosttrap";
> +
> +		igt_describe("Race incompatible PCS formats and switch intervals after the last session is destroyed.");
> +		igt_subtest_f("%s-contended-format", method)
> +			test_contended_format(fd, dev, require_method(formats, count, id), count);
> +
> +		igt_fixture() {
> +			peer = open_client(fd);
> +		}
> +		igt_describe("Exercise interval boundaries and every supported power-of-two interval.");
> +		igt_subtest_f("%s-intervals", method)
> +			test_intervals(peer, require_method(formats, count, id));
> +		igt_fixture() {
> +			amdgpu_device_deinitialize(peer);
> +			peer = open_client(fd);
> +		}
> +		igt_describe("Suspend stops all sessions; their trace IDs can be restarted.");
> +		igt_subtest_f("%s-suspend", method)
> +			test_recovery(peer, require_method(formats, count, id), true);
> +		igt_fixture() {
> +			amdgpu_device_deinitialize(peer);
> +			peer = open_client(fd);
> +		}
> +		igt_describe("Full GPU recovery stops all sessions; their trace IDs can be restarted.");
> +		igt_subtest_f("%s-reset", method)
> +			test_recovery(peer, require_method(formats, count, id), false);
> +		igt_fixture() {
> +			amdgpu_device_deinitialize(peer);
> +		}
> +	}
> +
>   	igt_describe("Check sampled PCs against a running shader and stop recording while a peer samples.");
>   	igt_subtest("hosttrap-samples") {
>   		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> -		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples);
> +		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, false);
> +	}
> +	igt_fixture() {
> +		cleanup_hosttrap(fd, dev, &samples);
> +	}
> +	igt_describe("Keep collecting valid host-trap PCs across PMC enable/disable, without changing the PMC gate on PCS stop.");
> +	igt_subtest("pmc-hosttrap-samples") {
> +		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> +		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, true);
> +	}
> +	igt_fixture() {
> +		cleanup_hosttrap(fd, dev, &samples);
>   	}
>   
>   	igt_fixture() {
> -		if (samples.peer_id)
> -			igt_assert_eq(amdgpu_pc_sampling_destroy(samples.peer, samples.peer_id), 0);
> -		if (samples.peer)
> -			amdgpu_device_deinitialize(samples.peer);
> -		if (samples.id)
> -			igt_assert_eq(amdgpu_pc_sampling_destroy(dev, samples.id), 0);
> -		if (samples.installed) {
> -			union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
> -
> -			igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &clear), 0);
> -		}
> -		if (samples.queue_ready)
> -			amdgpu_userq_fini(dev, &samples.queue);
>   		free(formats);
>   		amdgpu_device_deinitialize(dev);
>   		drm_close_driver(fd);
--------------Dto6kHhWnpAR4O9ssRJfEC0o
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 2026-12-14 04:19, Jesse Zhang wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261214092029.1179937-6-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">Validate interval bounds, format contention and primary-node access.
Check that suspend and reset stop sessions but preserve restartable
trace IDs, and that PMC toggles preserve host-trap sampling.</pre>
    </blockquote>
    [JZ] PCS<span style="color: rgb(206, 207, 210); font-family: &quot;Atlassian Sans&quot;, ui-sans-serif, -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Ubuntu, &quot;Helvetica Neue&quot;, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: pre-wrap; background-color: rgb(31, 31, 33); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;"> and PMC are independent profiling methods and should be kept separate</span><span data-rovo-chat-copy-id="c4001822-7617-4fbe-8c90-9315eac7d45a" style="font-size:0;display:inline-block;width:0;height:0;overflow:hidden"><br>
    </span>
    <blockquote type="cite" cite="mid:20261214092029.1179937-6-Jesse.Zhang@amd.com">
      <pre wrap="" class="moz-quote-pre">

Cc: James Zhu <a class="moz-txt-link-rfc2396E" href="mailto:James.Zhu@amd.com">&lt;James.Zhu@amd.com&gt;</a>
Cc: Vitaly Prosyak <a class="moz-txt-link-rfc2396E" href="mailto:vitaly.prosyak@amd.com">&lt;vitaly.prosyak@amd.com&gt;</a>
Cc: Alex Deucher <a class="moz-txt-link-rfc2396E" href="mailto:alexander.deucher@amd.com">&lt;alexander.deucher@amd.com&gt;</a>
Cc: Christian Koenig <a class="moz-txt-link-rfc2396E" href="mailto:christian.koenig@amd.com">&lt;christian.koenig@amd.com&gt;</a>
Signed-off-by: Jesse Zhang <a class="moz-txt-link-rfc2396E" href="mailto:Jesse.Zhang@amd.com">&lt;Jesse.Zhang@amd.com&gt;</a>
---
 tests/amdgpu/amd_pcs.c | 304 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 288 insertions(+), 16 deletions(-)

diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
index 421dcc5a9..dc01abb5f 100644
--- a/tests/amdgpu/amd_pcs.c
+++ b/tests/amdgpu/amd_pcs.c
@@ -5,8 +5,11 @@
 
 #include &lt;amdgpu_drm.h&gt;
 #include &lt;amdgpu.h&gt;
+#include &lt;pthread.h&gt;
 
 #include &quot;igt.h&quot;
+#include &quot;igt_debugfs.h&quot;
+#include &quot;lib/amdgpu/amd_pmc.h&quot;
 #include &quot;lib/amdgpu/amd_PM4.h&quot;
 #include &quot;lib/amdgpu/amd_registers.h&quot;
 #include &quot;lib/amdgpu/amd_userq.h&quot;
@@ -168,6 +171,164 @@ static void test_close_active_session(int fd, amdgpu_device_handle observer,
 	igt_assert_eq(amdgpu_pc_sampling_destroy(observer, id), 0);
 }
 
+static struct drm_amdgpu_pcs_sample_info require_method(struct drm_amdgpu_pcs_sample_info *formats,
+						     uint32_t count, uint32_t method)
+{
+	for (uint32_t i = 0; i &lt; count; i++)
+		if (formats[i].method == method)
+			return formats[i];
+	igt_skip(&quot;PC sampling method %u unavailable\n&quot;, method);
+	return (struct drm_amdgpu_pcs_sample_info){};
+}
+
+struct pcs_create_request {
+	amdgpu_device_handle dev;
+	struct drm_amdgpu_pcs_sample_info info;
+	uint32_t id;
+	int ret;
+	pthread_barrier_t *barrier;
+};
+
+static void *create_at_barrier(void *arg)
+{
+	struct pcs_create_request *r = arg;
+
+	pthread_barrier_wait(r-&gt;barrier);
+	r-&gt;ret = amdgpu_pc_sampling_create(r-&gt;dev, &amp;r-&gt;info, &amp;r-&gt;id);
+	return NULL;
+}
+
+static void test_contended_format(int fd, amdgpu_device_handle observer,
+				  struct drm_amdgpu_pcs_sample_info info, uint32_t capacity)
+{
+	struct drm_amdgpu_pcs_sample_info *current;
+	bool in_use = false;
+	uint32_t count;
+
+	igt_require(info.interval_min &lt;= info.interval_max / 2);
+	current = calloc(capacity, sizeof(*current));
+	igt_assert(current);
+	count = current_formats(observer, current, capacity);
+	for (uint32_t i = 0; i &lt; count; i++)
+		if (current[i].method == info.method &amp;&amp; current[i].interval)
+			in_use = true;
+	free(current);
+	igt_require_f(!in_use, &quot;Sampling method already in use\n&quot;);
+
+	igt_fork(child, 1) {
+		pthread_barrier_t barrier;
+		struct pcs_create_request a = { .dev = open_client(fd), .barrier = &amp;barrier };
+		struct pcs_create_request b = { .dev = open_client(fd), .barrier = &amp;barrier };
+
+		igt_assert_eq(pthread_barrier_init(&amp;barrier, NULL, 2), 0);
+		for (unsigned int i = 0; i &lt; 32; i++) {
+			struct pcs_create_request *winner, *loser;
+			uint64_t other;
+			pthread_t thread;
+
+			a.info = b.info = info;
+			a.info.interval = info.interval_min;
+			b.info.interval = info.interval_min * 2;
+			igt_assert_eq(pthread_create(&amp;thread, NULL, create_at_barrier, &amp;b), 0);
+			create_at_barrier(&amp;a);
+			igt_assert_eq(pthread_join(thread, NULL), 0);
+			igt_assert_f((!a.ret &amp;&amp; b.ret == -EEXIST) || (!b.ret &amp;&amp; a.ret == -EEXIST),
+				     &quot;Round %u: CREATE returned %d and %d\n&quot;, i, a.ret, b.ret);
+			winner = a.ret ? &amp;b : &amp;a;
+			loser = a.ret ? &amp;a : &amp;b;
+			other = a.ret ? info.interval_min : info.interval_min * 2;
+			igt_assert_eq_u64(loser-&gt;info.interval, winner-&gt;info.interval);
+			igt_assert_eq_u32(loser-&gt;info.method, info.method);
+			igt_assert_eq_u32(loser-&gt;info.type, info.type);
+			igt_assert_eq(amdgpu_pc_sampling_create(loser-&gt;dev, &amp;loser-&gt;info, &amp;loser-&gt;id), 0);
+			igt_assert_neq_u32(loser-&gt;id, winner-&gt;id);
+			igt_assert_eq(amdgpu_pc_sampling_destroy(winner-&gt;dev, winner-&gt;id), 0);
+			winner-&gt;info.interval = other;
+			igt_assert_eq(amdgpu_pc_sampling_create(winner-&gt;dev, &amp;winner-&gt;info, &amp;winner-&gt;id),
+				      -EEXIST);
+			igt_assert_eq(amdgpu_pc_sampling_destroy(loser-&gt;dev, loser-&gt;id), 0);
+			winner-&gt;info.interval = other;
+			igt_assert_eq(amdgpu_pc_sampling_create(winner-&gt;dev, &amp;winner-&gt;info, &amp;winner-&gt;id), 0);
+			igt_assert_eq(amdgpu_pc_sampling_destroy(winner-&gt;dev, winner-&gt;id), 0);
+		}
+		igt_assert_eq(pthread_barrier_destroy(&amp;barrier), 0);
+		amdgpu_device_deinitialize(b.dev);
+		amdgpu_device_deinitialize(a.dev);
+	}
+	igt_waitchildren();
+}
+
+static void test_intervals(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info)
+{
+	uint64_t minimum = info.interval_min, maximum = info.interval_max;
+	uint32_t id;
+	int ret;
+
+	info.interval = 0;
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &amp;info, &amp;id), -EINVAL);
+	info.interval = minimum - 1;
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &amp;info, &amp;id), -EINVAL);
+	if (maximum != UINT64_MAX) {
+		info.interval = maximum + 1;
+		igt_assert_eq(amdgpu_pc_sampling_create(dev, &amp;info, &amp;id), -EINVAL);
+	}
+	if (info.flags &amp; AMDGPU_PCS_FLAG_POWER_OF_2) {
+		info.interval = minimum + 1;
+		igt_assert_eq(amdgpu_pc_sampling_create(dev, &amp;info, &amp;id), -EINVAL);
+	}
+
+	for (uint64_t interval = minimum; ; ) {
+		info.interval = interval;
+		ret = amdgpu_pc_sampling_create(dev, &amp;info, &amp;id);
+		igt_require_f(ret != -EEXIST, &quot;Another client has selected a different interval\n&quot;);
+		igt_assert_eq(ret, 0);
+		igt_info(&quot;method %u: start/stop interval %&quot; PRIu64 &quot;\n&quot;, info.method, interval);
+		igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
+		igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), 0);
+		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, id), 0);
+		if (interval == maximum)
+			break;
+		interval = (info.flags &amp; AMDGPU_PCS_FLAG_POWER_OF_2) &amp;&amp; interval &lt;= maximum / 2 ?
+			interval * 2 : maximum;
+	}
+}
+
+static void test_recovery(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info,
+			  bool suspend)
+{
+	uint32_t first, second;
+	int recover = -1, ret;
+	char buf[32];
+
+	if (!suspend) {
+		recover = igt_debugfs_open(amdgpu_device_get_fd(dev), &quot;amdgpu_gpu_recover&quot;, O_RDONLY);
+		igt_require_f(recover &gt;= 0, &quot;GPU recovery debugfs unavailable\n&quot;);
+	}
+	info.interval = info.interval_min;
+	ret = amdgpu_pc_sampling_create(dev, &amp;info, &amp;first);
+	igt_require_f(ret != -EEXIST, &quot;Another client has selected a different interval\n&quot;);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &amp;info, &amp;second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, second), 0);
+	if (suspend)
+		igt_system_suspend_autoresume(SUSPEND_STATE_S3, SUSPEND_TEST_DEVICES);
+	else {
+		igt_assert(read(recover, buf, sizeof(buf)) &gt; 0);
+		close(recover);
+	}
+	/* UAPI: sessions survive, but recovery stops every started session. */
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, first), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, second), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, second), 0);
+}
+
 /* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
 enum {
 	PCS_SHADER_OFFSET = 2048,
@@ -189,7 +350,8 @@ struct hosttrap_test {
 	struct amdgpu_userq queue;
 	amdgpu_device_handle peer;
 	uint32_t id, peer_id;
-	bool queue_ready, installed;
+	bool queue_ready, installed, pmc_owned, pmc_enabled, pmc_queue_ready;
+	struct amdgpu_userq pmc_queue;
 };
 
 static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
@@ -241,7 +403,8 @@ static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgp
 }
 
 static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
-				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t)
+				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
+				  bool with_pmc)
 {
 	struct drm_amdgpu_info_hw_ip gfx;
 	struct amdgpu_gpu_info gpu;
@@ -273,6 +436,19 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	t-&gt;peer = open_client(fd);
 	igt_assert_eq(amdgpu_pc_sampling_create(t-&gt;peer, &amp;info, &amp;t-&gt;peer_id), 0);
 
+	if (with_pmc) {
+		ret = amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RESERVE);
+		igt_require_f(ret != -EOPNOTSUPP &amp;&amp; ret != -EPERM, &quot;PMC reservation unavailable\n&quot;);
+		igt_assert_eq(ret, 0);
+		t-&gt;pmc_owned = true;
+		ret = amdgpu_profiler_set_pmc(dev, 1);
+		igt_require_f(ret != -EOPNOTSUPP, &quot;PMC unavailable\n&quot;);
+		igt_assert_eq(ret, 0);
+		t-&gt;pmc_enabled = true;
+		amdgpu_userq_init(dev, &amp;t-&gt;pmc_queue, ip, AMD_IP_COMPUTE, 4096);
+		t-&gt;pmc_queue_ready = true;
+		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &amp;t-&gt;pmc_queue), 1);
+	}
 	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc &gt;&gt; 16);
 	shader = q-&gt;cmd_mc + PCS_SHADER_OFFSET;
 	samples = (const void *)((uint8_t *)q-&gt;cmd_ptr + PCS_TMA_OFFSET);
@@ -281,6 +457,19 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	do {
 		submit_pcs_work(dev, q);
 	} while (!samples-&gt;count &amp;&amp; igt_nsec_elapsed(&amp;start) &lt; NSEC_PER_SEC);
+	if (with_pmc) {
+		igt_assert_f(samples-&gt;count, &quot;No PC samples while PMC is enabled\n&quot;);
+		for (unsigned int enable = 0; enable &lt;= 1; enable++) {
+			igt_assert_eq(amdgpu_profiler_set_pmc(dev, enable), 0);
+			igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &amp;t-&gt;pmc_queue), enable);
+			count = samples-&gt;count;
+			igt_gettime(&amp;start);
+			do {
+				submit_pcs_work(dev, q);
+			} while (samples-&gt;count == count &amp;&amp; igt_nsec_elapsed(&amp;start) &lt; NSEC_PER_SEC);
+			igt_assert_f(samples-&gt;count &gt; count, &quot;PMC toggle stopped PC sampling\n&quot;);
+		}
+	}
 	igt_assert_eq(amdgpu_pc_sampling_start(t-&gt;peer, t-&gt;peer_id), 0);
 	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t-&gt;id), 0);
 
@@ -302,6 +491,33 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	} while (igt_nsec_elapsed(&amp;start) &lt; 100 * NSEC_PER_MSEC);
 	igt_assert_eq_u32(samples-&gt;count, count);
 	igt_assert_eq(amdgpu_pc_sampling_stop(t-&gt;peer, t-&gt;peer_id), 0);
+	if (with_pmc)
+		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &amp;t-&gt;pmc_queue), 1);
+}
+
+static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_test *t)
+{
+	if (t-&gt;pmc_queue_ready)
+		amdgpu_userq_fini(dev, &amp;t-&gt;pmc_queue);
+	if (t-&gt;pmc_owned) {
+		if (t-&gt;pmc_enabled)
+			igt_assert_eq(amdgpu_profiler_set_pmc(dev, 0), 0);
+		igt_assert_eq(amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RELEASE), 0);
+	}
+	if (t-&gt;peer_id)
+		igt_assert_eq(amdgpu_pc_sampling_destroy(t-&gt;peer, t-&gt;peer_id), 0);
+	if (t-&gt;peer)
+		amdgpu_device_deinitialize(t-&gt;peer);
+	if (t-&gt;id)
+		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t-&gt;id), 0);
+	if (t-&gt;installed) {
+		union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
+
+		igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &amp;clear), 0);
+	}
+	if (t-&gt;queue_ready)
+		amdgpu_userq_fini(dev, &amp;t-&gt;queue);
+	*t = (struct hosttrap_test){};
 }
 
 int igt_main()
@@ -319,7 +535,32 @@ int igt_main()
 		igt_require(ret != -EINVAL &amp;&amp; ret != -ENOTTY);
 		igt_assert_eq(ret, 0);
 		igt_require(version &gt;= 2);
+	}
+
+	igt_describe(&quot;An authenticated primary file cannot query per-partition PC sampling.&quot;);
+	igt_subtest(&quot;primary-node-query&quot;) {
+		struct drm_amdgpu_profiler_args args = { .op = AMDGPU_PROFILER_OP_VERSION };
+		char *path = drmGetPrimaryDeviceNameFromFd(fd);
+		int primary, probe, query;
+
+		igt_require_f(path, &quot;No primary node for the render device\n&quot;);
+		primary = open(path, O_RDWR | O_CLOEXEC);
+		free(path);
+		igt_require_f(primary &gt;= 0, &quot;Cannot open the corresponding primary node\n&quot;);
+		/* VERSION reaches the same DRM_AUTH ioctl without checking the node type. */
+		probe = drmCommandWriteRead(primary, DRM_AMDGPU_PROFILER, &amp;args, sizeof(args));
+		args = (struct drm_amdgpu_profiler_args) {
+			.op = AMDGPU_PROFILER_OP_PCS,
+			.pcs.op = AMDGPU_PCS_OP_QUERY_CAPABILITIES,
+		};
+		query = drmCommandWriteRead(primary, DRM_AMDGPU_PROFILER, &amp;args, sizeof(args));
+		close(primary);
+		igt_require_f(probe != -EACCES, &quot;Primary file lacks DRM authentication\n&quot;);
+		igt_assert_eq(probe, 0);
+		igt_assert_eq(query, -EACCES);
+	}
 
+	igt_fixture() {
 		ret = amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, AMDGPU_PCS_QUERY_TYPE_FULL,
 							    &amp;count, NULL);
 		igt_require_f(ret != -EOPNOTSUPP &amp;&amp; ret != -ENODEV, &quot;PC sampling unavailable\n&quot;);
@@ -371,26 +612,57 @@ int igt_main()
 		test_close_active_session(fd, dev, *hosttrap, formats, count);
 	}
 
+	for (unsigned int i = 0; i &lt; 2; i++) {
+		uint32_t id = i ? AMDGPU_PCS_METHOD_STOCHASTIC : AMDGPU_PCS_METHOD_HOSTTRAP;
+		const char *method = i ? &quot;stochastic&quot; : &quot;hosttrap&quot;;
+
+		igt_describe(&quot;Race incompatible PCS formats and switch intervals after the last session is destroyed.&quot;);
+		igt_subtest_f(&quot;%s-contended-format&quot;, method)
+			test_contended_format(fd, dev, require_method(formats, count, id), count);
+
+		igt_fixture() {
+			peer = open_client(fd);
+		}
+		igt_describe(&quot;Exercise interval boundaries and every supported power-of-two interval.&quot;);
+		igt_subtest_f(&quot;%s-intervals&quot;, method)
+			test_intervals(peer, require_method(formats, count, id));
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+			peer = open_client(fd);
+		}
+		igt_describe(&quot;Suspend stops all sessions; their trace IDs can be restarted.&quot;);
+		igt_subtest_f(&quot;%s-suspend&quot;, method)
+			test_recovery(peer, require_method(formats, count, id), true);
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+			peer = open_client(fd);
+		}
+		igt_describe(&quot;Full GPU recovery stops all sessions; their trace IDs can be restarted.&quot;);
+		igt_subtest_f(&quot;%s-reset&quot;, method)
+			test_recovery(peer, require_method(formats, count, id), false);
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+		}
+	}
+
 	igt_describe(&quot;Check sampled PCs against a running shader and stop recording while a peer samples.&quot;);
 	igt_subtest(&quot;hosttrap-samples&quot;) {
 		igt_require_f(hosttrap, &quot;Host-trap sampling unavailable\n&quot;);
-		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &amp;samples);
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &amp;samples, false);
+	}
+	igt_fixture() {
+		cleanup_hosttrap(fd, dev, &amp;samples);
+	}
+	igt_describe(&quot;Keep collecting valid host-trap PCs across PMC enable/disable, without changing the PMC gate on PCS stop.&quot;);
+	igt_subtest(&quot;pmc-hosttrap-samples&quot;) {
+		igt_require_f(hosttrap, &quot;Host-trap sampling unavailable\n&quot;);
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &amp;samples, true);
+	}
+	igt_fixture() {
+		cleanup_hosttrap(fd, dev, &amp;samples);
 	}
 
 	igt_fixture() {
-		if (samples.peer_id)
-			igt_assert_eq(amdgpu_pc_sampling_destroy(samples.peer, samples.peer_id), 0);
-		if (samples.peer)
-			amdgpu_device_deinitialize(samples.peer);
-		if (samples.id)
-			igt_assert_eq(amdgpu_pc_sampling_destroy(dev, samples.id), 0);
-		if (samples.installed) {
-			union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
-
-			igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &amp;clear), 0);
-		}
-		if (samples.queue_ready)
-			amdgpu_userq_fini(dev, &amp;samples.queue);
 		free(formats);
 		amdgpu_device_deinitialize(dev);
 		drm_close_driver(fd);
</pre>
    </blockquote>
  </body>
</html>

--------------Dto6kHhWnpAR4O9ssRJfEC0o--

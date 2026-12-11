Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9764606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jAGo+iog
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8798D10EE9D;
	Fri, 11 Dec 2026 19:43:15 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010067.outbound.protection.outlook.com [52.101.85.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DAF410E9FD
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:42:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AuDJIaK9m8ENuKN4Pyp1h7e7WVtZNekxvrP8/q6cVABieiBoM8kpBNlL5KueodHDEcDfiULWLfYXhmdAkn5HCWjSGDr997fjCWT44+pIAdv4EJ25s74Zad4revos8yu+fLyy9yRyISETk7awfqoFOpqDycJpdzw9SYLEZPq3GxEaFB7kHuTJzisshPJIWN8YYOr7ZKs5C3FkTYWLAiA6gBW8YfvmNpXJo7Ytr24oWgj0HWvb7lBumbmO77H7QLMHx5VRauaHJdjwFV9l5L0ZH265fimbAUYSlcldw1u19O3RbMUaub9WsvGxs7SaR8QFwt5S2xoQ4Et+0JK7G+lYbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LeyutJn6+SaE5irs4puRQYm7TjoCrNVFDtdCEVULJz8=;
 b=Uqx3GJg4oI4Uv96gjzFhluCgPQbv9vSjTMAoCzH2yPtKmuCxMNcpmJtphAf2HHkgr3u+kY+cnXtUEu4xD4Fadr2uyU4x9LgN3lIkj+Qfpmlkya9BE41BXH7TbTQAlRIt2oJDWscW0+1h7CdQCg1E36MvAZUb4asPpjJubPfpHsCtSIEJG3/UuT1CGm1xXv2xY3Wfhrxp8pcgnbtzS+QIvJy8Ac5u4JeA//mouOhaXbN9loVeJ9Ty/emFOoIsaEQyz259nMCa50uNuGDrP8l6EVDvv+WqM2UJahuYvxOArPI8l9LDzHq+7HZHTDYpm53ptD2MVuysM/YK0c6IIfXmMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LeyutJn6+SaE5irs4puRQYm7TjoCrNVFDtdCEVULJz8=;
 b=jAGo+iogiwYsv3C1W3EcWdAz0oTt2+SQxgv3n9xfjMykoTuBByfTkbGgwy7emIhTa2banIQbwo6K33xLLDrIKCDtD2+IZ7Rt5Lh0Y7Tlk2SHJkIdy0eMAQ4f7y0ZGnTQQ5ZO1Qn75cdfRlytqt7f14970iaIYOXqBPZ+4Se3dGU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW6PR12MB8705.namprd12.prod.outlook.com (2603:10b6:303:24c::18)
 by CH3PR12MB7596.namprd12.prod.outlook.com (2603:10b6:610:14b::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 19:42:00 +0000
Received: from MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321]) by MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321%7]) with mapi id 15.21.0688.010; Fri, 11 Dec 2026
 19:42:00 +0000
Message-ID: <cffc8780-7e37-4cd2-8f82-c186bb2587d0@amd.com>
Date: Fri, 11 Dec 2026 13:41:59 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] tests/kms_colorop: use nearest neighbor scaling for
 all planes
To: Harry Wentland <harry.wentland@amd.com>, igt-dev@lists.freedesktop.org
References: <20261130195642.140489-1-harry.wentland@amd.com>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
In-Reply-To: <20261130195642.140489-1-harry.wentland@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0038.namprd04.prod.outlook.com
 (2603:10b6:303:6a::13) To MW6PR12MB8705.namprd12.prod.outlook.com
 (2603:10b6:303:24c::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW6PR12MB8705:EE_|CH3PR12MB7596:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e33da6d-6fca-4bd9-807e-08df57bed2fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021121427099003|261022105027099003|261009223027099003|6133799003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: dB8M1L+54VsEPtpf0qL1HlTxb/y1VKSjU/A1c04h6fHbRwHRkfIFdLjyGC902zNyxPWo0Igk1Ri9SJW62zi0qDFdJ4X/IT7mhTu8zDl9AVJQgrpJ6umqiGb7zTbjcMe3LOkqQIO3KA9TUU+L7VLmFJF9S4Y5VlAHkQUp3tbwe8O6gP6uXP0pn1RURRTmGEWda4Eb7BsGKi3zR2Kx9dlg5SeJFbnTfHhG2mr2rX56vAkBHt7tEhWRrS5l2nfIys8NWfQQNijxMlrdcz5ShG9VnmYRt+r/dqvYenrYUuEhuGI5S6k5UcNfFV6hy8wvxcfP0PeHOgHpniEmde9/bbK+s76etczPynI+as992PxkwI43W+DqNQQMDhYLg57UbWPubxY/oIMSCz2MfL+J5pKMCaZsvqiIy6xeiXudkaLK06Os17fHEOad3yxZmjMtSyW9k2itgTbYo/4kHG95XbXmbHWu67SsBpoRbudX78WRgsxynmZsizri6xqKxdIJpXZhbyZgNf3AYqw1zInJZXQDeRTeZbTAHTT6qtfJXTNOCBGuioY4G/oyNXxuVzNe/ah9bjD4ZOqoGxdQ7bptdoeNpoIW+1Nsa3l1vS3jpz91IdBSO+HLAIXACRG+Ug9uo/EUgSTZQj2NnlztJMu8ohZY57tAdkDIlcCtWiNGIeFnn4c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB8705.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021121427099003)(261022105027099003)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0JrUUMyeGQzam1WY0NjckREeUR0d2J2Q1lsclNkMVl4TXN4aE1sc3pmSDh4?=
 =?utf-8?B?VHhSQ3ZsY3lWa3BWWHhiNWdlNjVBMHFVR3ErbW05WW16ajVqdm1MSkd1RkdU?=
 =?utf-8?B?dHhVSjdSY2kwT3oxQzJFQ0UxWmJSMHJLNUpGdnJkS3BMN2VXSytwY0wxZk90?=
 =?utf-8?B?Y24wanIwN0lRRGFVN0lrMmFlOGNSQVowZXU2RmZNYzEzMjdLRXkvb3lNM2VJ?=
 =?utf-8?B?MlVwdmFxeEt6Vnk4cXlBcW8wN2hoNHVkZkRMU0xlS0VmdzN2NFR6TXpNZ2Ir?=
 =?utf-8?B?cURUbTYvSmdIUTZ1RVZDWW00TzgxaUdPck1PWjhpMys4SExEd3VDaHJORkwx?=
 =?utf-8?B?YkxtNHYrOWlybDJxVnZQQzhkdnNjYzJhZURnN3NzejRXb2VvVjY5YXBTVE9B?=
 =?utf-8?B?dW4zKytlUHVDdnI5VHRkRXl6blgzTi96ek1KVDhqRUJUdHVZTnNYWDlQRHNK?=
 =?utf-8?B?dzBFc2JBRkJFTjg0VzFMSmhlUHNuamNsaGpTQlUrMkJTSlpjMkJmNFFTcWpl?=
 =?utf-8?B?ZE5OYU9wbTBPU09Rak9PZzVkL1M1UjdUOWhtLzNONy90cjNCZmIySFdFaW5T?=
 =?utf-8?B?cWVQUzhmZXhEMm91QUdBRjk4N2pvRkpTS0FseWVHSmt5U2pORmoxckxEMndZ?=
 =?utf-8?B?NlgvVGhGK1k2a0VrcEJ2V3ZJUkthZDJocnRmV2toQU53OXF6VFhNZ2FoUmNm?=
 =?utf-8?B?OFB3QnFTOVFYajNSSXE0emVoNG9OVVB2Y1A1aWhFSm85ejAzYmhrWkpKdktm?=
 =?utf-8?B?MGVSUUtVTjJYcFZ6VEgwNEpCbkNOT09OZ043Y3Z2WThEbCs4dDloMzAwV2lv?=
 =?utf-8?B?aUpTV1doTDA3U2pWVGxhQzFJZG0yS2JOcDhYS3VPeFovOFVucUlQcVJzN2tp?=
 =?utf-8?B?YXFyWE0vNU96OWJraGdCT285cUZXRE1LUkZFa2xRVGh2T1pHUlNha3hjdHpG?=
 =?utf-8?B?MmZQM3RSN3ZEYzZMUFdwSUR3c0VhS2pxKzlTd0EvRjJab3YrdCtMTGZyRWZq?=
 =?utf-8?B?ZVIyQXlvbXNlT0wrUitGaEovTHZrZ3BYN3dRTWNnanFrQndyQVBsVHBCVFMz?=
 =?utf-8?B?NEMrNHdQOFpDSEtHSHBRMUtEeEo0TDIwN2x1UzB5YnBsOUVyNFZwYzZyUDBL?=
 =?utf-8?B?eEhsdHhTczk1Ty95S2QxUWk3Skk4TVdYUXFHeTkycjAzT3R1S2kzVy9JNWJ3?=
 =?utf-8?B?RHpjd1pmSUg2dWFWbUNiVzMrQy9Bc002NU9xS1M5VzYrekpZR2NMbmhIMWMy?=
 =?utf-8?B?SEVOQWVYL1E5QmJ5VFRmdUJYZDZLR0RLTmdLMlBMaHR1SXdHYnhsYU1EcWRD?=
 =?utf-8?B?Z1FHL2t2OERxN2p5WmF6TllTQmdGZ29IQnpjbGlyb3ZabEJrSXFKcWFkeDBu?=
 =?utf-8?B?T1ozNFFTbGRYcTN1VnF6ZE9mZnZZYW9QVHZjbUVOZXY3R0NEUkt3MVo5YTZK?=
 =?utf-8?B?Q3hCaDcrK1RvTG9MNW5mL1dXT1RyS2hmUldGdUhmSUlWb3ZQT0R5K3NJVkxR?=
 =?utf-8?B?Y1luTktlcSt0STd6UG9COWJhM3V3RWIvSEtPQ3J5QzVlaVZWZnhtdStrdWlv?=
 =?utf-8?B?cndOTzIzeDRteGgzYWd5SHhWN3laZXJzMDc2Y1l2NDMwR3lGK2FUUWJ5Ujdu?=
 =?utf-8?B?a2VQT1ZqZmt5MXJ5dnJsS1VFU2U0dENFUVZwM2Z6blFRUGkzWGFZV1ZySW0r?=
 =?utf-8?B?N1pUcXlFNkdVcXZpNDhta1VZQjBPdy83MlF0SEoyNHFnSkZVamNPM2ZLQXZK?=
 =?utf-8?B?WjZEZVFNSDFieWJNVU5JSGpLT3lZOGkvbk5iV3U5UFh6Qi9JUDUrRGlFZ2Zm?=
 =?utf-8?B?QVZTWGdxWmdGbWlrV2dKaDhSK040YTl0T1hpMklBZzVFcEczMGJLbWFDTEE4?=
 =?utf-8?B?YnlBRk5mUGlRTU5uVlZaaU9ON1hzd2tMRGx4YmFIV2NBKzNidzZ0bEk3SnIz?=
 =?utf-8?B?U3AyRHhlUlBtdWlJL3N6OTlpU0M1NktqQlhRcW5Hd2lmbC9rQjVpdTA4eGl6?=
 =?utf-8?B?VWliNnVwblpOL29HcjJ1ZGM1TFRaKzdvc0wvaUd2dGpxSEpTR0crRVloVnla?=
 =?utf-8?B?VmdMbkNiU1YvMDl0TjVVMWMvRDFlMkoyWHVCZW4rSVpkRGJqSjZXMlVpemNn?=
 =?utf-8?B?bGpQZ2RjVmtJbG5uN3pjelAxYmpTQVpmRUM3aVZDcTAwQlNTWExGeGludXhL?=
 =?utf-8?B?Z2JCZ2xpWCs5MFc1VEZNSy9zbUVGWUNoejNMMVRBeUptcWtuOFBhNUQrVEpT?=
 =?utf-8?B?ZCtERU5iajRtR1l3T04yUWpsYVlRSHZZK3BTb3AxOXEvYXRiVXU3MWVXbHRh?=
 =?utf-8?Q?yf1qeY0I3gdlGaPHBz?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e33da6d-6fca-4bd9-807e-08df57bed2fc
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB8705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:42:00.7035 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2vb0z2uMImY0qTy5PcIahttlpMEEGnfmBcHaR4H3XBZFdYhXchKFW8vaFcz4dIr3DZjCfn/V3tjOPyfcLU86xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7596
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Alex Hung <alex.hung@amd.com>

On 11/30/26 13:56, Harry Wentland wrote:
> The subtests compare the driver output pixel by pixel against a software
> reference that does no filtering. A driver that applies a multi-tap
> scaling filter, even to unscaled content, fails that comparison. amdgpu
> does just that on the chroma plane of (unscaled) luma content.
> 
> In order to avoid filtering artifacts set the plane SCALING_FILTER
> property to Nearest Neighbor for every subtest when the driver exposes
> it, and put it back to Default afterwards.
> 
> Signed-off-by: Harry Wentland <harry.wentland@amd.com>
> ---
>   tests/kms_colorop.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/tests/kms_colorop.c b/tests/kms_colorop.c
> index c503500309b4..895179acb95b 100644
> --- a/tests/kms_colorop.c
> +++ b/tests/kms_colorop.c
> @@ -305,6 +305,7 @@ static void colorop_plane_test(igt_display_t *display,
>   {
>   	igt_colorop_t *color_pipeline = NULL;
>   	igt_fb_t sw_transform_fb;
> +	bool has_filter;
>   	int res;
>   
>   	/* Skip before the costly fb creation and sw transform if no pipeline matches */
> @@ -317,6 +318,16 @@ static void colorop_plane_test(igt_display_t *display,
>   
>   	igt_plane_set_color_pipeline(plane, NULL);
>   
> +	/*
> +	 * The test compares pixel by pixel against a software reference that
> +	 * does no filtering. Ask for nearest neighbor so a driver that filters
> +	 * (even for unscaled content) is not compared against that reference.
> +	 */
> +	has_filter = igt_plane_has_prop(plane, IGT_PLANE_SCALING_FILTER);
> +	if (has_filter)
> +		igt_plane_set_prop_enum(plane, IGT_PLANE_SCALING_FILTER,
> +					"Nearest Neighbor");
> +
>   	/* Commit */
>   	igt_plane_set_fb(plane, input_fb);
>   	igt_output_set_writeback_fb(output, output_fb);
> @@ -380,6 +391,9 @@ static void colorop_plane_test(igt_display_t *display,
>   		/* For RGB bypass, output should match input */
>   		igt_assert(compare_with_bracket(input_fb, output_fb));
>   	}
> +
> +	if (has_filter)
> +		igt_plane_set_prop_enum(plane, IGT_PLANE_SCALING_FILTER, "Default");
>   }
>   
>   /*


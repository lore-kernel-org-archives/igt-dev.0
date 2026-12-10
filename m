Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEC9606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 08:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cxGWqh8L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A15610E15B;
	Thu, 10 Dec 2026 08:23:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54A6810E15B
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 08:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796890965; x=1828426965;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=B/mvpuM3d8llmY8YI/SJLXtdVBNxWVfdRG34bB+a9tw=;
 b=cxGWqh8L1jHub7DhQH8RI5myHBK7Q98tRZ5971TxLH1YG7ZMGIunorK3
 NC4w5wV+jAjNnMLjiEjwYWFqohEno6eSLR85kBouShGUYTYuYT9FP3oS8
 8FOGsJ6a8B/POrMGiHQf3UA4S6zogNvAWZLjAudaejAvWOctu7MV2tYrI
 TUWjPV4CDnqaysUhyDhMUsmLbGQMIWB5tp0JhDSk0EJ78ryI9wwSIpDxN
 h9Duz8HPO3AKUT+G01dKQ2C+JirfKWTfInds+R/LmWn8XxQep8UZgfQQz
 NrBneQjLK6B+3qfPN6yid9tNQwk0vuxqM657oP2FfNYLbYZMK6l0BsMQP Q==;
X-CSE-ConnectionGUID: NZktXYm/RqW6RRNMQ10vJg==
X-CSE-MsgGUID: jPLIstOzRGOt/rPe/21v0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5924698"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5924698"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:22:44 -0800
X-CSE-ConnectionGUID: MluUW3THSfmAtY+8cvN91A==
X-CSE-MsgGUID: PKaWVxGRR/SgXOoM6pfFUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15691890"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:22:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:22:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:22:43 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.3) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:22:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PgJA83lsKE1MYRyEbqjWE6Rd794BtejJzwebqllp9iY+uVAD9LlUIfycRMwLnkJVa13o3/32i/+cibF97XX+27qhF6FVX5gYp9TWei77ku02nie2kNQjFm85bHa3VBkvhBLfHBqdbEWIFr4oIfVp9xwflOqzfpkCrvLtCmhhXc4Q4PfcldH+B97Sobt00v4yn4a8S8rfDfUF738FG5vpKXAIGo2Vrdpj/q0L6XQVsdf52/CmGPEKKz8AYnBxjm8+hTTw3JD8QycW+rOJKPOIKRJ85BBFmu+6bh2OEPLXzA7KWXwajX5EDaNltF0WHNIVhTunmATvlTKz+wUHoUKsJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B/mvpuM3d8llmY8YI/SJLXtdVBNxWVfdRG34bB+a9tw=;
 b=lL1S7I0czzYtpiOYE9G1S7PfttuEmUfzCnb2ix/4Q38+lxNfr7JEe/zNZjCZoiw+rZ0NOrESPT+cm4ZhSo42eLU+4WYrFg+N7plQ6Fzr+BiGV/edJY5sxdOC2S46ySHBSkEVcd8HD6m9ccUCRMRUuwAzUYyx09G+62FjMfSOAZhIAgjRG7aA3O7R9DcgiAxZXsXLhKfr+zDF4VWotQYcH9ISmhmhpS3tomuH/c/zVPeOrdp/UwmyVEG6gOBwZgR2R/1NcqjLUqhmDvBuWd1ZNiizQb9YCji57KpzkgUkkaHNZ3FS+/Mn//BH7NlVYnYGHOEZ6GNq2yP/sApnzDTCRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by SA2PR11MB4793.namprd11.prod.outlook.com
 (2603:10b6:806:fa::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 08:22:40 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 08:22:39 +0000
Date: Thu, 10 Dec 2026 08:22:27 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 05/12] tools/gputop/xe_gputop: use the shared
 igt_gputop library
Message-ID: <7h2bwx3xgzsahmvlfppeaomxa4djvczu5u7llym2qvlytsj3rz@wfdn4ctiqu5i>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <c77d8cda5233e9d27b94e10908290d6c793e0829.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <c77d8cda5233e9d27b94e10908290d6c793e0829.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: TLZP290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::12) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|SA2PR11MB4793:EE_
X-MS-Office365-Filtering-Correlation-Id: 5af493e9-1aca-4869-ff86-08df5696c154
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: lGPjjT/+sfnIdW58cgV3CJXr/uYPA6BRcMH9KfTW2zqj0/UMvtVPXcWpl0n8teisvCXPClpfeGONbnFkX8I2UwgghvGqYU/3XG42aaI8OUNglb5flCZqwzjBw2//pyC3QIsEYO+AcNI3N6OywK09Hww7041I5zoZ+pNfOuTjYO3aQpINd5dyw7jvukVInXsdfef4RSpziD3jK+DS2BBrABHz/vOa0NHw+OPSPbSDegz53NLXyptvWPvz6SqeSpnpI6AT9yQ2Om23JiNFNxqI7JtXMaWR2R2ASiNAcr5e3KxTSvRttE5c+B5Fd2H751oWSi8K+MNenQ+EZ4aynvCVYeINSrDhstKfzL3wC0aqqW8nMR8VxKf0s26B2zSj5+6Y7+uhiF2tliNZKgocaHfOxqw5QPFkgOtSZUXeRqG1eE91QXnKDlDkk70q6oWOm69cp8SZkOMrBkQozYT0QZTcD40T4Z5noGJiw4iTexcbVKMUIS05jq4DxEA8NYGVbk8XAmCuhZmB88CiKvefR0DPmlXSnMgeYkWOtJXQwr3+sXGz5zMbtGiGfzrd7pkdyM8lPqYrX5t9z3AYJrfbpxx9FoIgvbXrEif3do17LhGxSFuf27/s5m4LRzDPUu5TWTOmnLeEB+6kD9LHaWCXhFmKovkrCyGU3D3bDKH68grQypI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MW5TaVo1R0Y0aUJ4K3pReFBCam9CN2w2RDdiU1ovMXIvL3pwYjZjSTdpQ2Zi?=
 =?utf-8?B?OFdDY3gvQm1BcEFNUDQrbS92QlpJNzErMHNKVnhaQk1sNzh6Z25URHFtUzhy?=
 =?utf-8?B?N0cxZHA1aDRGeHJIemMxNEh2RXdjZElvcGFHaWdibXBLSWdrWFRxU25GZDBY?=
 =?utf-8?B?WXB6ZDNzUEZjSHVjWVJpWGRGZ0FJRjNYdEk5L25lcXo4VSsyRmpVbzdvYkpO?=
 =?utf-8?B?RFBhRXZwcmNuMWlrSm5kQk8yS0c4UmEwOWVjVjkzWktneUdheDQ1N0hQUVJm?=
 =?utf-8?B?WWFvUmNZRFNuYTdLdUFHM01oUDFoUXIvUGg0ZnZJbWt6UklTUmxPb0RHRTVE?=
 =?utf-8?B?RjdERDM1OXBQR2d2YnJnR29jdnFWWTY1RnNPZ3NWc1V3a0lmeEplaEhhdGs4?=
 =?utf-8?B?eWlZSmV6MENMRk5hSDI5Ly9ydXBBYWpTT2FGYVdDamxkMG8vZTRyQ0t4ZHNF?=
 =?utf-8?B?VjY3aFNVTnFtVi80KzJWYmZ1MldTVS9zV3dSMlZTR0UwYTVxK2lHN2cxaGxJ?=
 =?utf-8?B?ZGFodWFqME9FYzdKR21UN2JITXFwLzQrTzB2L2s1ZEFUQnkwN3ZoR3k5dDFC?=
 =?utf-8?B?eTd6V2FZZC9xbjEwU0lSZ2lybm9IaWhrMTVydkhlaVdDN2l0aDRWUk9nVlNq?=
 =?utf-8?B?MDVXN3dmYmlRbkRTNUQweUJBN280WmpGdlpFRXA5RE9wcFROMGxRcVUxeFJE?=
 =?utf-8?B?MXR6UE92RlZ6RTJWL3hWQUtxTThaOTNmdmo5TlFlcXN0ZnhHNnNyNk1JazZQ?=
 =?utf-8?B?em5OZ3lQNzFKMk9jeDNNcXBtdnVEWXgySnV0L0x4L1pYKzZTekFUNkpldDhO?=
 =?utf-8?B?OVhEWkIrVlVCWnc1NU0yQmFzeE8xdFlaSndwWDlWdUtsbWltcFI5Sml2M2hU?=
 =?utf-8?B?TVRaRFBXdEpFYXdLb3JaTlU4VThxbTRLYTQweG1tMEU0RGJVTVM1dGl0aDhn?=
 =?utf-8?B?eXJqNGdkbmlKVGRid01odi9kYlJmRmJlSTJqQmZNb0JGa2tLb001OU96MmYv?=
 =?utf-8?B?LytGYTNNbzVGUGkzZTAwUklQNXV3UXFLMDU5T3FJMFIzanV1bTAwR0JzN3FI?=
 =?utf-8?B?T0RvM1FGcXpBVW85YVJHd1gwWkV5RTBDQVRWMVlSWGlaN3ZsOERJUTkvTzI2?=
 =?utf-8?B?VlBuWkpXK20rWkRWQm93dU5QeXlKOU5DUDh2OWR6dCtkd2p3VS8vTm5jUmVt?=
 =?utf-8?B?Q3p4SmV6K1p1dVprRjA4UUs3WlVBVlVFZGdBZlg0MmVoc2tqYzdJR1l1c1FK?=
 =?utf-8?B?alNvVVFnN1c1bDBRN09yTEQ4QjAxT0VDL3FJQXFTNWIwZ2IwR3R5M2czTDBU?=
 =?utf-8?B?N2EydEFNV1d5Qnc1Z1YyM2hZd0tmNEYrd0tMaXdMQW1Sd043enhzb2U0M0tv?=
 =?utf-8?B?c2pUMlhPaFVhc3orOCtmR1VBY1JaVFI2WVNKbDlmdWxPMDJ6VE5lSEJPMUZy?=
 =?utf-8?B?Skw1Nkg1RjZjaEx5dUdDdGhWbWpuVlNLU0lIVmFBZkh1dy9DTURPM0VKMkZ1?=
 =?utf-8?B?dXJMUWlTZkNnOXFyQzdMYWQxOTIvRkprK2NDWjNhYkJiNjFiTWdTSkZ6N0Vt?=
 =?utf-8?B?OU0wbDVDRG0xUzhkL0VvTUNUWDMzSDJNWjEybGV6SHV1Y0JMdmJsV1lraXlX?=
 =?utf-8?B?VWpCSVFwK09PMGUwL08yZ0k4aHdzTmM4S1R5UXd3VEw2cS9lZFBmV2N6VEtm?=
 =?utf-8?B?MmxOSzU2aXR3YlJYOStuM1o0aHQ3WFhpNGEwOE1LenJuTkFwODB1akFEUGJI?=
 =?utf-8?B?eDVsOXNRbVFLNHF3QW44VlZUbjBPWXEwN1BndnZCSUx6UFF2ZVc3dlg5amtj?=
 =?utf-8?B?TmpHN0NtUDNQazFyblpmU1RmSVR2VWpLbVZUVS9JMUtuTEdOYjJ4ME5UMkZL?=
 =?utf-8?B?SEgrNmwxNVBlblpyUWhkYTYvbDVIS0FscFI3YjlpUFExZU14ZUIvTitsRThD?=
 =?utf-8?B?UTd4bVRHckxxZkJjQk83bmJRelZXbXZBNmVMZDlVTXd0dytBV3JOWmJJdGQz?=
 =?utf-8?B?Rm9VN3ZUM0xRdVQvQy9oZG1IZEt6dkQrUk95VHFQOHB5WmhnbmNnZy9DTmZa?=
 =?utf-8?B?R2xMUDZDYmljQlhOSVlJZlpnRjlKM0tZeExSNlVJYmxzOU1FanlybVQ2NWQx?=
 =?utf-8?B?Zmw5RGI4VlVvWERqOGlyajJjRUpMb3oxMllzdlluTXNJSmV4U2VTWmxWNnRh?=
 =?utf-8?B?R21wTHdibkllMkIzSGRMbFA4dXBLbzlRczh4cTNhbkJ5SVpYSVlkc254T2dP?=
 =?utf-8?B?dHdSQVczZHJ2dlNDeitKSGRsRDRiNXFFVzBhNXZJVVZWa2ZPdWVqR1VjZndy?=
 =?utf-8?B?Y0QzN2J0VmlCQ3dueWZqcUVJODMxUXF1Qm4xZzNRUzVIOHdKd3Vqb1dNbXpk?=
 =?utf-8?Q?fljvy+zfnAy2T8EU=3D?=
X-Exchange-RoutingPolicyChecked: kzhpEfZwtFwoKqkNfiVY5FH7ETAovNMiKzvPfmoxxzyPhRYbV+E3hBG1PYWsSFKvy9c4rltY+F1GWdR8ErS8bmTV1mSDr3VJ6/RV52beZJhr0HzupJ4gy7LE5VCnBBvD0rHUtG8fEiCSPcyuY05jrqA/lXDrqsjShU6rkMOQY9ul0yXD+XxNDYDkjyQ9pe5XVW0XO26t1EUSlMJbq/9qtpbiIK/vVhMQxB9kBNXTBpRljt5AMCw1j5KrVjg8iM2EAKyHiRXzT01/sHY50rDMCVjGIW57jRG/acocvh5ObWvZxL6SurmmbfWO+u7/CkbzSIz+CePDEt/fE1mXrgO+xg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5af493e9-1aca-4869-ff86-08df5696c154
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:22:39.9421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3HWpPN3n23xgs4z4KAPVMFhROsgijzbp6ES23KxVNXYxVdccyeEgUnv8b5uBf97O6JRNnv7F2Felh2uYAfSBWGhzwtrmfLidOg/5WjYn1b8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4793
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

[...]

> -static uint64_t pmu_read_multi(int fd, unsigned int num, uint64_t *val)
> -{
> -	uint64_t buf[2 + num];
> -	unsigned int i;
> -	ssize_t len;
> -
> -	memset(buf, 0, sizeof(buf));
> -
> -	len = read(fd, buf, sizeof(buf));
> -	assert(len == sizeof(buf));
> -
> -	for (i = 0; i < num; i++)
> -		val[i] = buf[2 + i];
> -
> -	return buf[1];
> -}
> -
>  void xe_pmu_sample(const void *obj, int index)
>  {
>  	struct xe_gputop *ptr = ((struct xe_gputop *)obj) + index;
>  	struct xe_pmu_device *engines = ptr->pmu_device_obj;
> -	const int num_val = engines->num_counters;
> -	uint64_t val[2 + num_val];
> +	const unsigned int num_val = engines->num_counters;
> +	uint64_t *val;
Are dynamic allocation and 'unsigned' keywords here just
preference? Or did compiler/checkpatch complain when they were
left in their previous version?

>  	unsigned int i;
>  
> -	pmu_read_multi(engines->fd, num_val, val);
> +	val = calloc(num_val, sizeof(*val));
> +	if (!val)
> +		return;
> +
> +	if (igt_gputop_read_multi(engines->fd, num_val, val, NULL)) {
> +		free(val);
> +		return;
> +	}
>  
>  	for (i = 0; i < engines->num_engines; i++) {
>  		struct xe_engine *engine = engine_ptr(engines, i);
>  
> -		update_sample(&engine->engine_active_ticks, val);
> -		update_sample(&engine->engine_total_ticks, val);
> +		igt_gputop_counter_update(&engine->engine_active_ticks, val);
> +		igt_gputop_counter_update(&engine->engine_total_ticks, val);
>  	}
> +
> +	free(val);
>  }
>  
>  int xe_pmu_init(const void *obj, int index)
> @@ -296,12 +244,14 @@ int xe_pmu_init(const void *obj, int index)
>  
>  	for (i = 0; i < engines->num_engines; i++) {
>  		engine = engine_ptr(engines, i);
> -		fd = _open_pmu(type, &engines->num_counters, &engine->engine_active_ticks,
> -			       &engines->fd);
> +		fd = igt_gputop_counter_open(type, &engine->engine_active_ticks,
> +					     &engines->num_counters,
> +					     &engines->fd);
You changed the order of arguments in this new function.
Preference or actual need?

>  		if (fd < 0)
>  			return -1;
> -		fd = _open_pmu(type, &engines->num_counters, &engine->engine_total_ticks,
> -			       &engines->fd);
> +		fd = igt_gputop_counter_open(type, &engine->engine_total_ticks,
> +					     &engines->num_counters,
> +					     &engines->fd);
>  		if (fd < 0)
>  			return -1;
>  
> @@ -312,15 +262,11 @@ int xe_pmu_init(const void *obj, int index)
>  

[...]

-- 
Best Regards,
Krzysztof

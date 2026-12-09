Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C2D606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FqCZcjT7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7FE410E0B9;
	Wed,  9 Dec 2026 21:55:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1841910E15D
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 21:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796853278; x=1828389278;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=vGLViwuw5GEVhWB5VnKCHWDHFsVP0Rs0pAp2+XrY1iQ=;
 b=FqCZcjT7b9eu3KHFTfBgrEdRow0c9bN3GZvyBqlIyqCqaDRnPCVPL4z8
 D3k50/SWZpqhHNkzIuU/cXTcKvjirpY5g6RSPAQH9PxAX9zcZKUkWrps9
 iT/yWlCrqw/gnt5p5cBQcDzvH4ABJNwITrc3t1VGFPoRrYrR0pFms3u7s
 5Vjr3xZ5kWXHiqsQFTANJ65B/yA0WfVqM38WuPmG3yihHWcMYn1K/mNE2
 hyJFwlLwAXZbXTJo4cYa1pTgVOxozPnKRFnq/Iptr13VQGF/3yaCjBkGY
 fYZjZnAlf4faTPxF+8Z9bfsOr40oBBYzbb5BlSHJWbbtTiuvoGwy0NfgH A==;
X-CSE-ConnectionGUID: N6ej8QShS+2/N+4QgM6DyQ==
X-CSE-MsgGUID: hSFP0FyYRvCaVHd0Q8Drgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5758533"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5758533"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:54:37 -0800
X-CSE-ConnectionGUID: pOIGvIvVS7mxzjkat9sR+g==
X-CSE-MsgGUID: PBKrzNAHRtyF9+loJd9MOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15303324"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:54:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:54:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 13:54:36 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.70)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 13:54:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u8HSKIJtBM8SK7pZu9hna8DCECA/JLbfOqA1SKmhsilH1JsM66pBAdrIcBTIkzhPMC+Qm9rmlSXbQUwgqzFr5Fgz+v467yIwPnsW9m8ZLs+oLw+cU+4dXH2fiBPWPjg/J7tWEUjPoWRk8+jsss6duMQc6C1W0Ni30ASAQRvVGPpS8CAe8itXD2QUuI1l5BIXrPOICW+eGAd/XbyNCzO1Ycp/zTwCcNe/bN//7SNFKQWJYqzqTM/z8snr+Z+suPv714DKswVDpSdD/lkZxTokS/0wO9PoO6qHy+ApBpo5SX95vtVF6NgBE892HN/oKfbuE/OMFt9YhhrnxiOki+Uy0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vGLViwuw5GEVhWB5VnKCHWDHFsVP0Rs0pAp2+XrY1iQ=;
 b=a7cKKuU6yy5HAT6o5eED3uGBwdKK61gbWXjxfpHSx3Q7nS7Olb3agu2ztRsuO42Rc4SlZbvR6yKqJBqy3LjwW4M8J+XKpmCsWnmETKxl2xeqqdhzyhEshzrfT+9f9CkKQkPOV2MZ948im7d1ocTWdrVeabvR6ltNRLLoRLi19gv+uNdaJ38WE82uhoii4PIo9iCf6FKB4KvjF+NdHd+hhrInkqYOmPdWaQWln+OGUuTWWGwN+MeKymmLo77lHHvizWKFGK3zg5IlfO/oGpCcMchmcG9yguJWFjsqqBxqnde9bpfXFdoxy5gQ5b6xQn6uAU3NiNzLuLfUT7LX9OilDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA3PR11MB9109.namprd11.prod.outlook.com (2603:10b6:208:572::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 21:54:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:54:13 +0000
Date: Wed, 9 Dec 2026 13:54:11 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Zongyao Bai <zongyao.bai@intel.com>
CC: <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH] tests/intel/xe_vm: Remove bind-array-enobufs subtest
Message-ID: <axnOAyt1aQlBMG29@gsse-cloud1.jf.intel.com>
References: <20261209215059.2547033-1-zongyao.bai@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209215059.2547033-1-zongyao.bai@intel.com>
X-ClientProxiedBy: MW4PR03CA0144.namprd03.prod.outlook.com
 (2603:10b6:303:8c::29) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA3PR11MB9109:EE_
X-MS-Office365-Filtering-Correlation-Id: b023cfd2-66bc-491c-6484-08df563ef64b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: pN9lcAvmSiqfKsey40oIZQqffBkGwxwyZM8gG4Ii5MkEE1CVcm6cbnay8Jm1ecXd4ooquSX5b2QwhDTbFuTu+kY7Opm6IrnVmdLIF4/RwSeCsHH4rSuWrjC018CDRlR3BoYQUWt+XhWK//Lg7BLTV0qPEStvC8kzvJBIMeh8xZ27bWp6XzXParwHybDVCPC3sqqcbZpMge82XjV49zvkdbs9sqHY1BPSeFhjxTWQ90WXFvdMe9Kg1xh0QyiTc9FTqY9lJbIOI5w8r6rdVTr6mhMzixVk1ODS5lm8G52GhITNo8mviIn2OP1vECUg0Y2LY3oYlc4gKXs9FOQT3UB/qr9KW/ACIQ4CmDpOpyk6+1FCoiV6BBSvYKzV/58UZymw6HHLlnwsYqVY0K0JHyYcHIcgAQ78R1YTodhxpN0QBNjNJ1dZJWKCHolevgZYkyvoCShvCLzNq1WsGeU0xB8ziuu/9/IJW7SyHVnFeAKjw43ix7RSD7nBdBXwIt6ERnTeogYBFRtxsmaI6pI/cVohqjfR9k1iEnifTtrhe+TWyuxLJRp7U9AusooObsciON63ConIQzERdWsSIzmkVY5TSZUwZBSLaSifkT2Ef9osm+N1lDUcdHhtiO5SYeLYvi75
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?THnefR3BJhEj2941GxNuas3/KO1aFXCPgaE2WGpZMnoG2gmhE712UX6F60qC?=
 =?us-ascii?Q?8uwHI7JNaLBkbYvHstY6Xn+2CjSKhyZ1cGf14MyYxMNUqHAyjthWC+heCTJ5?=
 =?us-ascii?Q?bgll4ig3S12FfFNFUb1JKRx6hKc9jcmd4Kg6tAlshV70XMOKjTHS3ZwmPfxp?=
 =?us-ascii?Q?B4uzqbdkkdJ9fTNesTZxhXFxClXUdY0fX3yuOAWzHk/TMzoIAk2BziwI3fO1?=
 =?us-ascii?Q?nasz+DmjafZYxvNJl9Fn4QJjR1ceSQM+iZxAsr+Yrf4/XlhJbujZ3xKZoV0l?=
 =?us-ascii?Q?4vW7D8Y1y5v+et8MULl4/NRVRWp2w77ceHTKYDsQ8eFNnmcfW7FG1gKvmTht?=
 =?us-ascii?Q?h3VOx9QZQldBiwx5xkyT5DNmo8x0kUMLV2vKj6Yoe1BLkG8QywPebKF4eqSi?=
 =?us-ascii?Q?PKdZwq9yamDJggwvAVxXE5iqYwgHeVUkMv6O6fnrObimwMv5Fo611dYXdmK+?=
 =?us-ascii?Q?mUPihKi7GfJusgSXEZWjL/aQfgBBOIDGADyJuBPlf2/2uj4whhnY1Malaa+V?=
 =?us-ascii?Q?rkVFh4pjNv2a0stYnfladab4z8s93PbRSacerABuORzJHGuxTRUZumQL9GNX?=
 =?us-ascii?Q?SzVVGKOzJGgq1Omf7LQpxQEoIJ3N5Nk6l68A6F8bPXQEX+r5f6a2Sr3i5GRL?=
 =?us-ascii?Q?kh3c4AsiRSwvfTyVQFzk6XsiZOZpuzNUn6EAAJfHV4wneSS0zIIak7OwfAk7?=
 =?us-ascii?Q?K0Jk2QUEWO8v9MHaeW05aExDUU+3vlaKMRdVnKKGowQOtJifmTeJitgzVfyJ?=
 =?us-ascii?Q?6o/6LIADiB8dyLJ2QutIDMnMeK4ozpuvjO6+K3kJenL7nwBh0Cwn8FlMxHUz?=
 =?us-ascii?Q?NlCQrg5mSFzO+fslNFgXk7oWNgogRHS9HkOvD4/0oFVQnFM0QetakobDZzfY?=
 =?us-ascii?Q?2Hzxq8ijRQ/kQuYxGBRFWss64tduNaY+aBMp9PXqmZ7XBPF25r47ySQkwqyP?=
 =?us-ascii?Q?z9jJhTyeIx37RBkn83pb/bg1AQLcDeg8KpoKB3y3n5anu2kfpltFCcLRE6oE?=
 =?us-ascii?Q?cOAucUj6C2Ry/medR1Hpf27R9pe8cpbtOvu9f8N91GLKAUWzpuGqxiqdQ+GA?=
 =?us-ascii?Q?ffqRoQVLpllrhY/fPRA2bdS3HnT6faXONtNXPPWviL29kV9R68+iBmXo/Gf0?=
 =?us-ascii?Q?ynsV4Xtc+N+xat8rhsgmwTVxTq8T+7yFw0HYxm4u1xs53ZM32VzsSTGVpWfD?=
 =?us-ascii?Q?2tc6dIMqq9o9BndOt0Hho6w0viVb/9ZMFpRkIA5r5i8eNBv4yV8853r2D7DD?=
 =?us-ascii?Q?lC4XqHNNGVah9UcOznwTN/x0dQGbMCnw4aRmjztabWPtUwrkrs0so89BKsho?=
 =?us-ascii?Q?JufdRw1qtuCMIpMhbtInKjGpIMg074opuNsRzSwkhjBqbk+gBAM5mVOUzBk7?=
 =?us-ascii?Q?2AtMkurFZNNO0U2pytSBOEguUJTJSOV3ER3smHQDza2T5uplcUnRNZTPvUfD?=
 =?us-ascii?Q?vaibthj99KEU1FsWcAfCPzHuMP0x3dE0Gj9/Tm8ZeMOAiUS5eszt0s4u5SF2?=
 =?us-ascii?Q?vXEOVynd5dKwzhWAxW+I6acW4VRG5A8qQigFUt7J9QNR6yEsaHTvFLYNk5a6?=
 =?us-ascii?Q?IarNNeP3jOFRiJWR28P0JRpI3f9iqRAKRM2Hw33Y0RJzt68l+329g8XQxn6z?=
 =?us-ascii?Q?MHC3LehDjps6p4jKpTuN7a6qZlWwEGAsNn810NZ71vTf/98ic3ziVrM/qxfI?=
 =?us-ascii?Q?vd+bgamBMMIWCZFJ+TktmQ9Jy+LAvhwy2RuB/UXTFjtxjfPlsz4csDtjxxWz?=
 =?us-ascii?Q?LTaTQaSIwg=3D=3D?=
X-Exchange-RoutingPolicyChecked: etmrSbxwEu2RCinVR+8aGGLW6o6bPy2o86x1+He5Wo/FlCorX8rFiR03wGcCoqKOTaqtYddmH6fF7iddhIBnqetbXyxS0jOzH8H0SHR9la5w63OrMJKWtitY3GwczaGYOlGu3+n9E8ZKG5I8AwfpEGlIgc/6Pel/gBCRXSB138txz5TG/y0FwHtoS+QMmlF469rZqlU9InyzHR6nMR7e7Vslfi/dti+wGh7yDDrYsjZJ4T3ZUb4//0GVPGFg+8q25xPSz35BMVsjfRvkYiprMo1NLHfB18DwJapCR4LolYkm2HODBCznnAPxsiMDVxLyoiDBPCo0drZF3LXlyXk2eg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b023cfd2-66bc-491c-6484-08df563ef64b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:54:13.1151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UOGyD83VrffCaIyEp0j4rgVpqaHZn1joU+dOqLaV3xmPAWsqlmcOUTpPAUR3bjuNbrBKKRnvgGD5cSEk/IY6lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9109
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 01:50:59PM -0800, Zongyao Bai wrote:
> The bind-array-enobufs subtest expects a large VM_BIND array to fail with
> -ENOBUFS when it exceeds the GPU bind path's resource limits.
> 
> Kernel commit 48eb42245fea ("drm/xe: Enable CPU binds for jobs") removed
> that GPU bind path. The ioctl now succeeds for the array used by the
> subtest, so the assertion that it fails is no longer valid.
> 
> Remove the subtest, its test plan entry, and its CRI blocklist entry.
> i915 test coverage is unchanged: xe_vm is a Xe-only test binary and the
> removed subtest exercises DRM_IOCTL_XE_VM_BIND.
> 
> CI jobs using an older IGT build are unaffected. Test lists generated
> from the updated build no longer include the subtest. Static test lists
> that still name it should drop the entry: igt_runner reports a skip
> when the removed subtest is requested on its own.
> 
> Link: https://patchwork.freedesktop.org/series/149888/
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9424
> 
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  tests/intel-ci/xe.cri.core.blocklist.txt |  5 ---
>  tests/intel/xe_vm.c                      | 47 ++++--------------------
>  2 files changed, 7 insertions(+), 45 deletions(-)
> 
> diff --git a/tests/intel-ci/xe.cri.core.blocklist.txt b/tests/intel-ci/xe.cri.core.blocklist.txt
> index 2dafc1cc8..86ab11347 100644
> --- a/tests/intel-ci/xe.cri.core.blocklist.txt
> +++ b/tests/intel-ci/xe.cri.core.blocklist.txt
> @@ -82,8 +82,3 @@ igt@xe_evict@evict(?:-beng)?-large-multi-vm(?:-cm)?
>  ##################################################################
>  igt@xe_survivability@runtime-survivability
>  ##################################################################
> -#Obsolete: CPU-bind implementation replaced legacy GPU-bind
> -# mechanism
> -##################################################################
> -igt@xe_vm@bind-array-enobufs
> -##################################################################
> diff --git a/tests/intel/xe_vm.c b/tests/intel/xe_vm.c
> index 30a264a4c..7c868db30 100644
> --- a/tests/intel/xe_vm.c
> +++ b/tests/intel/xe_vm.c
> @@ -1073,7 +1073,6 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
>  }
>  
>  #define BIND_ARRAY_BIND_EXEC_QUEUE_FLAG	(0x1 << 0)
> -#define BIND_ARRAY_ENOBUFS_FLAG		(0x1 << 1)
>  
>  /**
>   * SUBTEST: bind-array-twice
> @@ -1086,11 +1085,6 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
>   * Description: Test bind array many times
>   * Test category: functionality test
>   *
> - * SUBTEST: bind-array-enobufs
> - * Functionality: bind exec_queues
> - * Description: Test bind array that is deliberately oversized to intentionally trigger an -ENOBUFs error
> - * Test category: functionality test
> - *
>   * SUBTEST: bind-array-exec_queue-twice
>   * Functionality: bind exec_queues
>   * Description: Test bind array exec_queue twice
> @@ -1103,10 +1097,11 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
>   */
>  static void
>  test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
> -		uint64_t addr, size_t bo_size, unsigned int flags)
> +		uint64_t addr, unsigned int flags)
>  {
>  	uint32_t vm;
>  	uint64_t base_addr = addr;
> +	size_t bo_size;
>  	struct drm_xe_sync sync[2] = {
>  		{ .type = DRM_XE_SYNC_TYPE_SYNCOBJ, .flags = DRM_XE_SYNC_FLAG_SIGNAL, },
>  		{ .type = DRM_XE_SYNC_TYPE_SYNCOBJ, .flags = DRM_XE_SYNC_FLAG_SIGNAL, },
> @@ -1129,8 +1124,7 @@ test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
>  	igt_assert(bind_ops);
>  
>  	vm = xe_vm_create(fd, 0, 0);
> -	bo_size = bo_size ?: sizeof(*data) * n_execs;
> -	bo_size = xe_bb_size(fd, bo_size);
> +	bo_size = xe_bb_size(fd, sizeof(*data) * n_execs);
>  
>  	bo = xe_bo_create(fd, vm, bo_size,
>  			  vram_if_possible(fd, eci->gt_id),
> @@ -1152,27 +1146,6 @@ test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
>  	}
>  
>  	sync[0].handle = syncobj_create(fd, 0);
> -	if (flags & BIND_ARRAY_ENOBUFS_FLAG) {
> -		struct xe_cork *cork;
> -		uint32_t vm_cork;
> -
> -		vm_cork = xe_vm_create(fd, 0, 0);
> -		cork = xe_cork_create_opts(fd, eci, vm_cork, 1, 1);
> -		xe_cork_sync_start(fd, cork);
> -
> -		sync[1].handle = cork->sync[1].handle;
> -		sync[1].flags &= ~DRM_XE_SYNC_FLAG_SIGNAL;
> -
> -		xe_vm_bind_array_err(fd, vm, bind_exec_queue, bind_ops,
> -				     n_execs, sync, 2, ENOBUFS);
> -		/* destroy queue before sampling again */
> -		xe_cork_sync_end(fd, cork);
> -		xe_cork_destroy(fd, cork);
> -		xe_vm_destroy(fd, vm_cork);
> -
> -		n_execs = n_execs / 4;
> -	}
> -
>  	xe_vm_bind_array(fd, vm, bind_exec_queue, bind_ops, n_execs, sync, 1);
>  
>  	addr = base_addr;
> @@ -3464,26 +3437,20 @@ int igt_main()
>  
>  	igt_subtest("bind-array-twice")
>  		xe_for_each_engine(fd, hwe)
> -			test_bind_array(fd, hwe, 2, 0x1a0000, 0, 0);
> +			test_bind_array(fd, hwe, 2, 0x1a0000, 0);
>  
>  	igt_subtest("bind-array-many")
>  		xe_for_each_engine(fd, hwe)
> -			test_bind_array(fd, hwe, 16, 0x1a0000, 0, 0);
> -
> -	igt_subtest("bind-array-enobufs")
> -		xe_for_each_engine(fd, hwe)
> -			test_bind_array(fd, hwe, xe_has_vram(fd) ? 1024 : 512,
> -					0x1a0000, SZ_2M,
> -					BIND_ARRAY_ENOBUFS_FLAG);
> +			test_bind_array(fd, hwe, 16, 0x1a0000, 0);
>  
>  	igt_subtest("bind-array-exec_queue-twice")
>  		xe_for_each_engine(fd, hwe)
> -			test_bind_array(fd, hwe, 2, 0x1a0000, 0,
> +			test_bind_array(fd, hwe, 2, 0x1a0000,
>  					BIND_ARRAY_BIND_EXEC_QUEUE_FLAG);
>  
>  	igt_subtest("bind-array-exec_queue-many")
>  		xe_for_each_engine(fd, hwe)
> -			test_bind_array(fd, hwe, 16, 0x1a0000, 0,
> +			test_bind_array(fd, hwe, 16, 0x1a0000,
>  					BIND_ARRAY_BIND_EXEC_QUEUE_FLAG);
>  
>  	igt_subtest("bind-array-conflict")
> -- 
> 2.43.0
> 

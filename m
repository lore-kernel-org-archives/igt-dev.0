Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CF7606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 22:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BU/irBcO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96A99112386;
	Tue, 15 Dec 2026 22:49:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C8B9112386
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 22:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797374917; x=1828910917;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=M7+tIrR+UEJIg9dqTW1ejRyNiGTCfGP2rcD4+r0oKSo=;
 b=BU/irBcO6M7c8FcIORcf3uG/Kr/XIgeSVrpgC7B8O3Vo+T+JQSGXyof+
 u78Qgx0G/kbm6Txe46ZftCjsqt8Eq7hZ9dfQkQg/iD2osl88OXTaSiodq
 bBhJ1CmlhgM2e5wYWWJh6McYiKbdNQJR3cRf+yduITfrui6T5tl1pis6W
 pdzhumJN93uQtgS9lnd86EZWfwcNTH4ZaGoppjGDboAZQcJqzj4444wN5
 FbBBWZhZwCd7nr39ha+Re4YRmZF+Is6MHHedoY1wzprI46pFJ/Kb4ksJu
 ZN4/urVRZ6VkrtsB5Ck8RidphWcCFCV6BGRFIpcjI+s0sIwXCE+3CmmED A==;
X-CSE-ConnectionGUID: C4z+aW8ZRtGmzofZlko7qA==
X-CSE-MsgGUID: 2BLXHpyIQpOZwD29LqdHLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6353722"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6353722"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:48:36 -0800
X-CSE-ConnectionGUID: ZJ+SgwtvT0aPY4WIfnsLFQ==
X-CSE-MsgGUID: o2hH/dNgQHCiIVrL529cJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="16991693"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:48:37 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:48:36 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 14:48:36 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.44) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:48:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xh7KfFbAO4jnRTRDGhBfm5E1CSac26jJvL+L6nfIjM4uqJD3Tc0A078qLIPNbzu16xNof5IP2FU/aagWV7XYruN+uS+w6YDRY7RbKcUmmHa+QKMfPNfKkxryyxxPJzWRIZ1TdppAkwMk8TdFxfSmB7UWUI9l3oUMc3VC6lgLMJnRMDT1TV4dEdIfgtI2TC21/JvEOM93iJ/B2g2nBmmHtncTnanlqnWCN+viqdG+RZKq+A1kFkq/D3tLmx25eg7Op7gjgawq4ucw8s4mSsh1mNOIFjbO12JRoauxI6Mq+LrTvP2DRtrpf8ePk/jxYiMWdG0UJlsEmZbZqXuQ3EqwSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M7+tIrR+UEJIg9dqTW1ejRyNiGTCfGP2rcD4+r0oKSo=;
 b=V+MZoGHzsE5bSlNqjHtw/50hKwJLX3pp2cD1GAOLhf74h0YyaG89CPp9IFrB2111D8+L7A06KhMCK1keMgznO9XBaDEQSPXR5GoiqM+WLq0ovbrO5S5WE3HjBQl3MMoe9pkpSj7BF1HHS+Ton29T7KiNRojT2G8UjZQNTTm+SgROiYmhlN3+hZ3JLKlQoaI8HIWckabIv1UzRcYlyTgusCKXn3AyyqdpBUUYtESRxKglO4KqvUs4KTs8zDNFX+WqsXv+zfeZjimOw/SZQS6JwurDABgpAQAHHTE3Pp/4+8yF1pMvcPlsp8ddHT+wDa9qSdbvMgcfjFRcBQ3tApk2zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH3PPF018EB8BEC.namprd11.prod.outlook.com (2603:10b6:518:1::d04)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 22:48:32 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 22:48:32 +0000
Date: Tue, 15 Dec 2026 14:48:30 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Zongyao Bai <zongyao.bai@intel.com>
CC: <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH] tests/intel/xe_exec_system_allocator: skip evict
 subtests without VRAM
Message-ID: <ayHDvk/VcbcBGovJ@gsse-cloud1.jf.intel.com>
References: <20261215222630.3019482-1-zongyao.bai@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215222630.3019482-1-zongyao.bai@intel.com>
X-ClientProxiedBy: MW4PR03CA0222.namprd03.prod.outlook.com
 (2603:10b6:303:b9::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH3PPF018EB8BEC:EE_
X-MS-Office365-Filtering-Correlation-Id: 29e04764-f52d-4619-75c3-08df5afd8b68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|261021121427099003|10067099003|261102123227099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: Ln6U3uEmwr6dWHdS+6SnCZzyOUMrIS/FGgCiVnCbqoMlHUuXIlK3TsT14KlVtelq5OpATHWP0phVUKHfbIiI/ICYMpug9lsOJ8rTTl2ig4ry5xfh/X0v/9FsTcO/ZqeoUYH36c9pfWRxuYusZtEyr5bMjXR1eK+cLt7mZ5ZhYRUAoLe1ZuEz/AU7bKMSt71gCkqV/AUjVgn8k8uuSDqA7+tyWWn2+7+a+chaCQe9Mupf1Ova/8I2QW6zc7F/UastGrEDYAoGOKK4CewYL5g/6PvH8w2MQsYAyUlDtnJd05bc+Kvt622JI6S4urMn/ALD9lDp73+THENbp//aE9Jr9BrEata3jOfyhZHFBaewFUyLneH5S/zc9zOc6sDD6qUBtvaTe8o1679JodI624QctGnIy/C5rPw1nyfKyVeQ6Fln9UYn3sjKxSlghR/ci2pAOK+Y+ov7jNEPkFGAAQliGmoDiv0ncLpExl31LXLI7w+/I/GmIohlakQBJsOb/vYGyrLYHsuTFYCHjIw2WySImUQAf4tbNpfHo80eN2ABX1xTcJBfPOdbv67GriPCF10VtaRtEoEOG/rJLIxCna/PDEvOICK/06S3tNE8VvGLhZcblRFah4WKi9pKcJE2OVnhqgV3gpeifwMlLJVVgqkVCD7E2NE3dHLdl+EEqI2S0II=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8ZgZT6gMSwDE2rUcRIGaFJ13EuP9GUu8RFH7BwqF8IGT7ShExcQe5OWSI7cj?=
 =?us-ascii?Q?0/G+vRNIb4dSo7BzVEhpjQ39CkfNp5B6acboOWYmJrnPdjcoEHUYcqhszBSo?=
 =?us-ascii?Q?zia3jBEZf3S0mFeDiC+bEKNQagQOWIVf+bN1iDHiAmZTvsd4cfajaQWHFr37?=
 =?us-ascii?Q?1Pk+L3+NYwkx5jr/ozBtyiRbKYdexODZHTc1Sn0cnzYv6lgzXl2MOgl9Xj6O?=
 =?us-ascii?Q?v+UsJdH54Unv3GI6LlzakSlvgU+H1+0veeIXlZ/3DXC30xLHEm5Qnc+E1EK6?=
 =?us-ascii?Q?htKl9JYEY4RKSJM2R8g0HnDqbMvWaHJYJ9peoZP10r7d28ngwtH6DS9yeymT?=
 =?us-ascii?Q?pJs84Hrp94C5Es4s6RE2ooeuk+TO6IFCnjTtFvLipbSsH+hIXZVrHAum/qpt?=
 =?us-ascii?Q?ESFkKpuGUW6Ohi8Y+Pr4oYFms9qshS0fgyVpfXDZF8EetTITzy6HVpCCptRi?=
 =?us-ascii?Q?5YWpnIGzjqu94bBK3+21FGEXvuPQuNfdFXqOhD6FYS2pJjBZzH8SSNsPHE8u?=
 =?us-ascii?Q?pNyQXrAU/ahA0lzsMLr/jFjaM26JKW4pnxlLlAOd4AXjUmuNx37Fx8OnbtpS?=
 =?us-ascii?Q?QfRrru6CUU/Wb1h7A93Nq1rfNcYJoGbdDC5f3YkbopCBauNViGoviKUV1dSq?=
 =?us-ascii?Q?N/i2IYEHz4syYJEheyQV4oYvlpb7sbhMprFcQ3nW+25ijEfKuv5rPKiT8+X/?=
 =?us-ascii?Q?UJHp6mtxkP935WsdhN0uA7XhEBifEYvJ8KFWL56bigviDyJ03rV8sKHj4I30?=
 =?us-ascii?Q?VFOPeNQztrVVtw3Uq94yy+TYMLnbeXD5R8ljSiH9VZs7ciO0k3vQrnAngg4+?=
 =?us-ascii?Q?sO12b9Qh4qFqmrmCU0e0ZT+PwYh2Jz8WhB1tru4hOxQ0OAoXOD8pu8lH+5bb?=
 =?us-ascii?Q?ZgVPsTl0LUUXTiPLoFxrniNtDWxvHZXyPdxH8w1mhQayJhAmRDuNGqYw5dbK?=
 =?us-ascii?Q?d5weIYRtMnE4O7tDm3AhoYWuLUJxYKBC0HKEme6K7g1+dbyrGbcSg1Q8nrwQ?=
 =?us-ascii?Q?43cnRdCUmaCFxXyHxE49duPob2DIBFtgIH+G0TEfDyg5Omt76o3iFMoSD1oP?=
 =?us-ascii?Q?ZtGZOM0iFjFa2OYYWVBRH17h/YYsrQFcT3PU0kkmJeWjyb1AipxkXIx4Razt?=
 =?us-ascii?Q?9RrmgDRrr4ggmtM4e+kO9XOkAPuOF7N1LYxVU0XaJgPhEuFhxpc0vOmzCZN7?=
 =?us-ascii?Q?OSp1+H46DTlEr6Ws2XsvLGKt6xebDueQ5SmJ8KEDeUmTwRcPqWtQVqq2fgaB?=
 =?us-ascii?Q?Rv0Dgt2BrXJJUBh8ZjSR0CTAzYUv4o1wS30gfbH/ErNlDEzPr8L+u89AHHja?=
 =?us-ascii?Q?5jyR1TCwimtToscK4LVxPvyUoLelTPJQ2Q4RrstizaSntf/84tDrPzkGSWEm?=
 =?us-ascii?Q?kSa2fZE3EGWAzs7ReDVaxFWRhmxpTtRmPuKMe/SEALcut2Kq+ZMR1VsbF8Uw?=
 =?us-ascii?Q?03Z0LhU4tWWNovDEKySsPFJkZsIwKse8yPam6IORyRAU12WbL+46f8oQAeSI?=
 =?us-ascii?Q?QDeMUMrnNiDEQyJWJzwD8HWqPf7c/2+mcDqzADKUm8XbGO5smF023203FBEE?=
 =?us-ascii?Q?nQunKRG6Hhh03FyzY7LWs3QB0JI68j5G4PXlyyo8F4eVKOqorIGwczKaD8Ge?=
 =?us-ascii?Q?GHrudLWFvk7FKG9QJU673K0nuOsr5J8qs+ixEQCY/SqBJoRMBHlSYU5NpY5x?=
 =?us-ascii?Q?Mt1No66NsUsSe0MqO7/F9mwBhj3U/vhabpBXbEUpKoIMqI/7/kjWLNMDq2tn?=
 =?us-ascii?Q?U1Rjla4t3Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: BhwE8an0omDterkJKe98evPtMlvnoJGB8HOUl+w/OXRp6HbvdGmbj81O2BIvE0MyP1jwJtav+u6hewzInov16iKEvnmNKVJ08tHcE/ojrnhzhER+NVhfIQOqZH4GV976lOhOKBgXUm2bHkACpGFzFuixUrUBwjF8AalmDSwuQOJgE5sk1UWfVgN5OCEA1jp9ydm1xW/hAH4Zx9LsVaix3bzpQFPxj3AzOhEMeoNNlRzC/pFPE8EhBSf+eTCpVhOBDX8PlkXZtiuM9Hcb+neVZO+0PJMw50HI+mstlAGN7tAfCbEqCnJPV54bWtk6CnCN+tTyVEnvIlObtfESnJTWpw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 29e04764-f52d-4619-75c3-08df5afd8b68
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:48:32.3869 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EcqB5ULZUFOL/yCLluKPWsjybH8RbwHRxkPBSAOI/q4xnI6GkXQI+luEQjMfzsy7ibxfgwR58GLgfhWBbO3spg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF018EB8BEC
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:26:30PM -0800, Zongyao Bai wrote:
> The evict-* and processes-evict-* subtests size their allocations from
> the VRAM size to force eviction.  Without VRAM that size is zero, nothing
> is allocated and the subtests pass without testing anything.
> 
> Skip them when the device has no VRAM, as the other eviction tests do.
> 
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  tests/intel/xe_exec_system_allocator.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
> index 55e06aa2a..538c10fcf 100644
> --- a/tests/intel/xe_exec_system_allocator.c
> +++ b/tests/intel/xe_exec_system_allocator.c
> @@ -2880,18 +2880,24 @@ int igt_main()
>  				    CPU_FAULT_SAME_PAGE);
>  
>  	for (const struct section *s = esections; s->name; s++) {
> -		igt_subtest_f("evict-%s", s->name)
> +		igt_subtest_f("evict-%s", s->name) {
> +			igt_require(xe_has_vram(fd));
> +
>  			xe_for_each_engine(fd, hwe) {
>  				many_allocs(fd, hwe,
>  					    xe_visible_vram_size(fd, hwe->gt_id),
>  					    SZ_8M, SZ_1M, NULL, s->flags);
>  				break;
>  			}
> +		}
>  	}
>  
>  	for (const struct section *s = esections; s->name; s++) {
> -		igt_subtest_f("processes-evict-%s", s->name)
> +		igt_subtest_f("processes-evict-%s", s->name) {
> +			igt_require(xe_has_vram(fd));
> +
>  			processes_evict(fd, SZ_8M, SZ_1M, s->flags);
> +		}
>  	}
>  
>  	for (const struct section *s = msections; s->name; s++) {
> -- 
> 2.43.0
> 

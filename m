Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133F0606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GiokG+XY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B868810E354;
	Tue,  1 Dec 2026 01:24:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A5C110E088
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087675; x=1827623675;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=m+4xKRsaA8wR7gswH4U74s4kGSD5NQegDGlCz3LKRzo=;
 b=GiokG+XY2BTAsFV7/WgFzJZdWm/64e/MRP9BiwWF+GYLmxTZ+nDYXkrd
 bOADttUPiCr9jPuCgTU0DSXsHjbQzLeXcU3RCUQlxa2MODQyt0xgaAoI4
 vVhiZhK8Jl8kp+34YJZ+ZTLfIqrHLtJrPIlKcmWrTewyKo1L+k0s+vugu
 7PPw8dfNHK3en1BP+JKY7Qme71yaKvCuEiNimi7sHtxAyPoxlNzg9FpPt
 M5CyAhq344DnEVJ0rr6w5wwj936yvajO5QY/g+nvgHGrL4MzUqh7o/R4v
 BqIgEZmF6IqoC4edhX/UzOZ8CoUQtjotUTp0rW6OUU5fmRAvJGNebx4R8 g==;
X-CSE-ConnectionGUID: qYcoB7MfT/SMqcz5mN/8OQ==
X-CSE-MsgGUID: 5j65RllJRoKWIjL//RGmyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5008997"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5008997"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:33 -0800
X-CSE-ConnectionGUID: 81WNKrZBTByR20XXdrVUuA==
X-CSE-MsgGUID: wMsl6QseQCOjn7x3ff6gnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13218706"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:32 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H9iwMZjV7dRjpHUuTnt3E7Jnx1HsGIbMfwd0KbQex1kMzZPbxBu7kDI6T/0gzrJ6tBgR0CtmutpcJKgg2EZyEQ2qtD9uXxG/xmE4O78CaExXh5U7npZkdlhGGaMa/MSimL8en+AVi1fx9294Wq6jygMpH37DgXUqrIMBS2QFOQURm5wBujIe49WmQfRo2s7aEb0VwYmCcMZLo4XqLt7AVg07gOwG4abJuZabjwzqVsdhK3ElJ+4THAVLaICb6Drd1Tr2sQqbL1F5xPDzm+Is1vsq5FwcEnJkWtafyv4XD2lzn6Q7qCRMik/aK9L/lrn8jEa8XpXQ+/fvMz/fBGOO3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m+4xKRsaA8wR7gswH4U74s4kGSD5NQegDGlCz3LKRzo=;
 b=d5unzIonzWF1T41jQXlvqaUqpntyTJIS2Iv8J3QsJTCJsyscDzS1DJSI/e9E+uR+DRGK5JsETTxxAqVX5lMBH9joqtbzNlXC95dUg6ZRBO8bNU1Asc5yDvdRT2Gxg9PhXS3YxQOYPx6K+F8esFwtHvKtkra8QLYSy0X841OmI725sItDW9T3VmaF0uTyVa1IITJEQI/TT/WRgbwa0J+kZVTJVMBlBR9+QHquO9XGGOJeXJBBjMLprV3dOVbz/sgkVd7JFCoC4NgoiwTUBZIx5C0dQFy5YRaEhrSyM5a4fnJCqqbMGmP3siRGSnSR+uwRb2LgZNwaQNsjjShf6S5Buw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:27 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:27 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 10/11] tools/drm_ras: Show retired pages
Date: Mon, 30 Nov 2026 20:14:05 -0500
Message-ID: <6222201946fdb9b0d5d1864599e44a082f38acaa.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0063.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 92d3f3af-f8aa-4fc1-de9f-08df4f4871d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: DAo+1LTvHQ6DBRbmVVR0I7m4C+aRVU1+WXZRw+cKYxwpi5xWUmIrYLIhkoUYumZZv8JivOnSy2+rbG/V0f5d6fDn0yjx8wlLIR4rLZ9pwXSiuhdscT9H1iE19QzdChMEpy/9acfdiUSXTexuhwJSEo8bzaJqpDQ7TXAX4s820OcVdKHPELFTw63Qu+7H+m1Lspr+cdZ8un4XzcE1JjmMvZHaJAEQ1Obbxv2G+gqIch8I5IRf5aHjbxErmYq7RDXZX7mBbe+Yv4vIgBKDge1S0TY6JzUyXlvukD+2Pm3A55I+m/qHps0yXQwogN3Um93lUW+zWNGp+0oUeSgIF7ytMQakZkeZ0FZsOHWmQ3rP8zNc787gpKHU1iwdWZ2kAd012iiubj7TwHd3GlYFUAg4HYLHIISMqWxFFFS2QDqf4PgRlyiNf1SDooSiy66EOaZt5ZnT2b12lVheLwIMowbA3E+Qz38/9+Nkksjnku5UbKhbVKS1S64iSWGjeUNDOc0yqKWGEqkE0XwiVIcrmPCVyn7RzubWjWA4q4KwI1hPw940x73hLBjyWzDi14boY0kkkW9FA6HbJj4vpX2vThbfR1wwu5rVwBq+XzP07JphAGxJ8TWghKHEgBTvgc5toobd1bpvELxY3U66VU5SKwk2u2xW+SgvQcqEz1SiKLF9SS0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1ILiMewaxGHNtLXAdaUIbu5xTwupyXjKGpobYaVXsYGGsCHPtHY/mCJJd4E4?=
 =?us-ascii?Q?avYMnFAEhPszBWMZhgzhab2VZG08yUNha8/9y2le9JrxCOSpZDfHsAIAz4NJ?=
 =?us-ascii?Q?kHoRngsz2nLmc9GRaFXQI4pbeV4KaIRq2YShG0M0rxJqlvt5djgombxVz2+w?=
 =?us-ascii?Q?GWG3Me4ho7C37t/zbROuytwrQv8SKk8G4B6uf+odrG0jSKrfcEOmz1VbKRf9?=
 =?us-ascii?Q?hV3kVD93TWEj+lgSosBEJ6nCzA/EgIlg08rhW0mhJEjOq13J2kIREFijWnzU?=
 =?us-ascii?Q?DXBnkmOL1avfDEniPciRdPduQZk2+sjL1g2xNiuWPgFZ94QThxw5Mq/JKPmP?=
 =?us-ascii?Q?AZJj7qQgavKkmt5x4Z8BKHcK874TQ9dZu9JHEyoDwkbOwRBq2dZIzOuplgZw?=
 =?us-ascii?Q?CpGquuvgzN4cuXPwqfDWQ78weS2St2bzOAwftWgp2XmrwzUI7VGwRdNxlg5v?=
 =?us-ascii?Q?df2QAc/78zN57uZZaKDy5hI4wgPBWgR0v0sVd2jBSwo6qAN/fHScoR5/U34C?=
 =?us-ascii?Q?ATn6RHGkxaXPSAl1dT08B/ssqeo5suUfYahfjku6Wc44qxgBzYuw+Z2tGANY?=
 =?us-ascii?Q?T2eD7i53gx01q6b+xNoUb0LowMnhsp1OF1nCPCTqRwowc2HelVObZJzPKYoJ?=
 =?us-ascii?Q?DvmxAMywGroJZQ1r3B8zfDdWTonYwSbs7BASA6KoTIW3Y97hapNo8aPjS2Sy?=
 =?us-ascii?Q?u8eNbeRn5H9gnOaBW9CCGDI5W5wuC4fX8Ahzu7Sc+s9QKBCYSgBnsM6LKwk1?=
 =?us-ascii?Q?H1/hjNsyVzRXfed2q/EOUxato39DYJAYSAp/7DsBia+4GqlrG0YQ+2jfhbpl?=
 =?us-ascii?Q?ly/lrrlNbnS/aFJrxoNurkLU1eHuEZF/nz4XFbNQO+Jy/N/IaYXWp9ZQtXnl?=
 =?us-ascii?Q?I/iOp5FK07FJ0noBphxiiuRsoJh7lJP6CIjW4XMdypTqUwwXoUb82V4WDMpU?=
 =?us-ascii?Q?DNDAsZCBabeA4gDJnLqx+6sUOS5cKJT/qB4VohKfUr0Y98P1DmZboq3cMHF9?=
 =?us-ascii?Q?q0GVG+ENX0SdwJ7FTV0ljuK/oDtyjSPD/jbm9CGjBeVgotFWRDZVccH7AYrD?=
 =?us-ascii?Q?Q6Kyu869y3Oo/U83ZXvm0VmpGzv9hN7SAUvZ45+vnmBaBdB6TtxQS4ynHtGq?=
 =?us-ascii?Q?4l6F3o/SEifjzRfDsd4hZXhRxp6sL5orgr3AQFNOdCJB01JEFfbCC1xPanIG?=
 =?us-ascii?Q?1jmIk8FStfSVCZL3qKyn2+IUzJe2VuqQ2CM22gHK3Ry3MVrrmrb1PH7fqkLC?=
 =?us-ascii?Q?LzFkpEL5QQvPWZ5lthZvwIpyrGEEccmKUA+M5QcuKXFAEfcpuk4Dvgx4qN0M?=
 =?us-ascii?Q?kSWM+L+XPoLfDG6yEzSgGV4zTicvo/4Vk5hPPv4xtU+j1fIf1ilIE3oFBsBA?=
 =?us-ascii?Q?JTAAeRQUjgttXkkhTotaNOSSjStVv/u3dUJRKZG/H0fnesYFy2xfPZCyO1E+?=
 =?us-ascii?Q?rOHBjLfl5+5VWTUsem6tOgPlwjXL2q4g26b1/q2vPIFHVUnfPTpTzRBqYj36?=
 =?us-ascii?Q?+d21xsjACMGTKQxJGzef6RspwU+EGdPRmN2EbBddbeHXhxm57DTT2kF8EYWb?=
 =?us-ascii?Q?WQIyO02IndPHiyME4lymIknygBqLdLHr2wJcudLV3LuncYWqEBFvkfJkX9gu?=
 =?us-ascii?Q?57ux3kF/8v2OFCQ7hRfBeyOm3MA9X0ECG8Ua/Ce3QrnK8OVxo+KmxQolnyEz?=
 =?us-ascii?Q?uvd/gGZ37i/eZKBGdSY6ms1+V+oHEemCy4IxbDxWYJmNRSCJPz8CY/PEbewZ?=
 =?us-ascii?Q?JanQXr8Hmg=3D=3D?=
X-Exchange-RoutingPolicyChecked: JpoBoCAHzXySR5whYfGsT1hAz4RAErPJkB4iB21HTx3Lc+6igb+XKnHUg9LU37TdlTvJJ51LLn1uI2MLUJqCBlRhvIB9WQV0tNKSnjB5cg4jKOQ1s9M4yKEnS3t2qe9gJnui0i1iZFOTgtOj1VLn2FKKYq8xsMybQnRMRORHJuRyELCZsDu8HKmwXom3dhd+nvxVcTYid/B9E1jd1uN+/wdJ/2wwCWqXT50EWMwOpaEP/4yQVVd5K/z47QR6loC8EZ/ssXSXE2LyOSHKE+hE+py9bFh9A748xmo1RZInjCI2mjgf71bPBTI2BQcJtJh2nSDzWOenB2TfrMfqH7pcgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 92d3f3af-f8aa-4fc1-de9f-08df4f4871d0
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:27.7480 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0oPd4rlQ0hAy6UsxDqMNPoM3R1aWPk5j0AmX//i/K7UQkBuWigem7sCTiEHLEe8Lg1IIKt5psG6ddHsV/oHBNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7374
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For retired-pages nodes, show the maximum number of pages that can be
retired and one line per retired page with its address, size and
status:

  # drm_ras -n 2
  max-pages: 64
  0x00000002fb5bb000	0x1000	retired

Tested on BMG with simulated retired pages.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tools/drm_ras.c | 33 +++++++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/tools/drm_ras.c b/tools/drm_ras.c
index bcb0558f1..3daf8c0da 100644
--- a/tools/drm_ras.c
+++ b/tools/drm_ras.c
@@ -19,6 +19,13 @@
 static const char * const node_types[] = {
 	[DRM_RAS_NODE_TYPE_ERROR_COUNTER] = "error-counter",
 	[DRM_RAS_NODE_TYPE_TELEMETRY] = "telemetry",
+	[DRM_RAS_NODE_TYPE_RETIRED_PAGES] = "retired-pages",
+};
+
+static const char * const page_status[] = {
+	[DRM_RAS_RETIRED_PAGE_STATUS_RETIRED] = "retired",
+	[DRM_RAS_RETIRED_PAGE_STATUS_PENDING] = "pending",
+	[DRM_RAS_RETIRED_PAGE_STATUS_FAILED] = "failed",
 };
 
 #define name_of(names, i) \
@@ -43,6 +50,26 @@ static void print_error_counter(const struct igt_drm_ras_error_counter *counter,
 	printf("%u\t%s\t%u\n", counter->id, counter->name, counter->value);
 }
 
+static void print_retired_page(const struct igt_drm_ras_retired_page *page, void *data)
+{
+	printf("0x%016" PRIx64 "\t0x%" PRIx64 "\t%s\n", page->address, page->size,
+	       name_of(page_status, page->status));
+}
+
+static int show_retired_pages(struct igt_drm_ras_nl_context *ctx, uint32_t id)
+{
+	uint64_t max_pages;
+	int ret;
+
+	ret = igt_drm_ras_nl_get_retired_pages_info(ctx, id, &max_pages);
+	if (!ret)
+		printf("max-pages: %" PRIu64 "\n", max_pages);
+	else if (ret != -EOPNOTSUPP)
+		return ret;
+
+	return igt_drm_ras_nl_list_retired_pages(ctx, id, print_retired_page, NULL);
+}
+
 struct telemetry_fields {
 	struct igt_drm_ras_telemetry_field *field;
 	int count;
@@ -154,6 +181,8 @@ static int show_node(struct igt_drm_ras_nl_context *ctx, uint32_t id)
 		return igt_drm_ras_nl_list_error_counters(ctx, id, print_error_counter, NULL);
 	case DRM_RAS_NODE_TYPE_TELEMETRY:
 		return show_telemetry(ctx, id);
+	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
+		return show_retired_pages(ctx, id);
 	default:
 		return -EOPNOTSUPP;
 	}
@@ -163,8 +192,8 @@ static void usage(const char *name)
 {
 	printf("Usage: %s [-n <node-id> [-s <field>=<value>]]\n"
 	       "List the DRM RAS nodes, or show the content of one node.\n"
-	       "  -n, --node <node-id>         show the error counters or telemetry fields\n"
-	       "                               of a node\n"
+	       "  -n, --node <node-id>         show the error counters, telemetry fields or\n"
+	       "                               retired pages of a node\n"
 	       "  -s, --set <field>=<value>    write a telemetry field of the node\n"
 	       "  -h, --help                   show this help\n", name);
 }
-- 
2.56.0


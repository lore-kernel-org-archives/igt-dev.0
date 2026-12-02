Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A58606A32C
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 19:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ig3c9kiF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F35610E011;
	Wed,  2 Dec 2026 19:49:59 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010045.outbound.protection.outlook.com [52.101.201.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28694112487
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 19:48:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xXNmaV5PQ2u+PXqadCO4WSIpltXdhrR8WMifhHM8ybmtw+oqiO+fMdhgYXFZvDXU82DLDx2Y7DtvrOm7/zMX5RLfFppb8gXFqIFpREDjWhUtx5Iaxmk4l1t3wMsPnvKhmz3NK44fbRhPuIrM+yNDaURTWsIye0s+sCOk7EiCciStWr37PKdQc5TSTftEXnEZMJ3Dh4LDa0XUQIUyzZz/A74VUvaV0cBjVG3sXny0NAx4ZPTL2sC73fnZqKCfDrEr2mhcL48bxhiDaOfXodt1exYzU0H4TiM9rP+qq8RPpgan95scig5LD0YxOYxR6YbaDyEE8I/FuL/J+mFPXHnnpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CbGGPpkQo4muIw+WI13YykB3ViQe+WkF2uW+83hTwag=;
 b=C35bX7kznOVPbDT859agPOhvo7dDXUS4i/7JmqS1/ZeLhYw0z/TgrB2Yl88lIA1B/cVfCP+EWv2EguyAQiB6KuvCZKYeKrwHm+4hdDv+vvq2qe91WkR+yWypmgKggg4d6vHjqCMw3mNQDP9Ot42PBH0oVTAvr+HDzS+cFYSaTWiT9L+NBsBC+wHH1dSzxdp6tOMyEykWrrkwBlbJkijraF0qGrNsvkWKGMnKhC4DZxKitx/Hu7GzQ8yHmH6uWu2+DSLNtAQ51Mjx5H9F3xsmu6gKUzd4QBGlt4A91jEdsD2Umzc1QtW6DO4d+6CzlvMoKIkKj8GoSwPREhFEKPdTAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CbGGPpkQo4muIw+WI13YykB3ViQe+WkF2uW+83hTwag=;
 b=ig3c9kiFCanpJsIiPCC/d0tXrSTymLEwXQdBTU1fdP6frr0qA8fI5loooLbTtzu+w03FJKqO004N81K7a0F3f7IpY3v4Awtqxn/bTHquWjY4ELEO8R7k0Xzxox8CXVtd9972QSYoZgYrGNlUH1CF40PJ2xbcQ8FN53ujVOX7g8A=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by DS0PR12MB8455.namprd12.prod.outlook.com
 (2603:10b6:8:158::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:48:48 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:48:48 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t 03/10] tests/amd/gem_list_handles: Test the userptr
 flag
Thread-Topic: [PATCH i-g-t 03/10] tests/amd/gem_list_handles: Test the userptr
 flag
Thread-Index: AQHdYv3jccY0OaUP/EKEfgN01XiCDLdKZdsq
Date: Wed, 2 Dec 2026 19:48:47 +0000
Message-ID: <CHAPR12MB999247AACACD5F09F969415517EF4C2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-4-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261023145032.22650-4-tvrtko.ursulin@igalia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-02T19:48:47.669Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|DS0PR12MB8455:EE_
x-ms-office365-filtering-correlation-id: 49af1bf9-fb74-4c99-adc7-08df50ad4825
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261102123227099003|261102130727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: 6npWFnIqDhiTIvRWoGdn8lemKVrLjS4Ta617zC/74Ov5GaC+RPFhWSGjbOP5XPsE5G1huY5NGCrRY6Ocw1w3QTA5Ejl6WJzbypWmrevzo5YD4wZOCibKwT6cxbI3k6dXoBUA0jDxipf0pU9AQtten3hwpK59kgl4+6bGILsyoeLnwrlmRcwWDAMTSBzOJCjDB3pCzQGZWajXjDukVoVmKbVCt2sx/EzHlSuvQvGNQTdH6pb6oEo2CGiCW8EmbmMWiBKFe/v6cswtUispxWDCaMIvvCOKAorfb/eXq6lcZmpjPZNpQ2n3q0qRWOXxb6Zo7Q1oOrDtNHTK1yZJkPDpwETM+VRl5LIuR7gHjZzf/Woz364HAxbou1lR+3RfweoDvNChhidlkgwUxvwE9GXGtiGP01ckBUGm1cLV80vTMX2LOkgpC1P/hD2HmLtllzaKUUot/9QLd9z0F6YJO7QXWMChKhei4iC4/vuJg0VAtS8zX/bzP1xUI8KwCoX9FUBQH39JzroR+sC5Kda2hr9dYL/zEvaCnMMfz36pk2x1pJFL7hEcG8MTLadhwPNf+BKQYRzHq/vHwT1w6EPftaSBSmTBSJvWWcutfJXcO2kt6vjGuAqCVzlv3DtIa3PN3a+liMxXlFp19SQx83tl/Ghub6VNeWcd7rSIac2n4CSYcTrUdiONyH5Ad8k7lJ2DTlDu3tlLzO2RK+B8owofG4g0ESnfpoDJP6wTa2Kryr3pu6o=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261102130727099003)(261026121527099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?22QaC5T8LiWkNMKG/exjS+tPBnq9IEd1stYcqpuWy6MVUb4uZIYRmKa3LLeX?=
 =?us-ascii?Q?xq5llWZNpNCFYzMdFIBEqo9vjgVWrrHttIFiJSBNaGDcWl2CBIKsAxN4E7k+?=
 =?us-ascii?Q?/RcRsCyNLyIlatsIWptCGnOwrjXYymXTS2FzWoRBw9Jqaj7/uSlByaQwR+WR?=
 =?us-ascii?Q?uHgBMP8SbOokHhB/zDxbD3RcrrC3bt/FK9Vdo52com7oCBbGhsjdY8BwUxq2?=
 =?us-ascii?Q?AXcns3qyI+7wixn46db+JCbt5dM9HqoOELCAQQFdI8QIshz/Nen6Dcr7lpRJ?=
 =?us-ascii?Q?dnRFRkVjGWs5sqoanQFzZC/KxGnMaFAJ/vRynZgDvFrqVcbE9ej5f+x5lf82?=
 =?us-ascii?Q?/hePNeFLDdh2YboCxCFMhdzBP7Ibh4E1kNt4r6+bavTR58iUhVDKcivnUqtW?=
 =?us-ascii?Q?/wSODZL4MCpvI+PoY8RPaON5oIh8jUHG9VW4xDs7nTDIMeHzbR6rh/936Sj/?=
 =?us-ascii?Q?aDVtbZI0iAK/uKIO/RRfUCxLiRtMMVbmHz4iO5HeSJcZAquzBCH4Y4oZGzCS?=
 =?us-ascii?Q?ZlWeUXbY7p1YQPuo+rPRkloEf2lEloUYT9ykErzQKUugoeLfQC2W9LakcNZU?=
 =?us-ascii?Q?R5GKzRS/2FOLQk0Jw7XklPsFUx/jMWOFrq0A+TmL/KXBqQDNC/MKjJPDTTTm?=
 =?us-ascii?Q?6qEynHHr8Ku/d4rA5fI4W58rY/QLP2Nut16nqMK7tEmXyTTPIcdFAjKuz/cD?=
 =?us-ascii?Q?zVK0Y63jjCaP5KqiRoCmoIKc5JQRNbvOgv3DagNYDILqSUzJytnsxgLUMyVV?=
 =?us-ascii?Q?VEn+xsm8yza9+ADKuF7PLIjygB52agS9L6hvKUMawaBjtDdsNJF4EZZPvjfX?=
 =?us-ascii?Q?uGs6p9hVyMvsipbHjVj7v0tBch4nnmLyGWxKeYLWpiVkmC2ntvXUXCp0hooK?=
 =?us-ascii?Q?EKHNsFlLFXXyFcGyyodsAVAEhz8JQVwzIK1IUqHDeY70UuLXCs2tM49XOAx1?=
 =?us-ascii?Q?68um2fw7KabbXeNYPfvoRE+we+u8CLVhUA5TFKwgo3NnDoUDufPoED3urmL+?=
 =?us-ascii?Q?nmjd/T2+EpV7yETN1JDU7psjCsYI/UaIZmfN4rfaruVnAinUNV9uHyO9Gu29?=
 =?us-ascii?Q?k3jW3lUHLqyISW8W97Pb2bj3JUVHwPNCSau1eswj1+10GW+7GR6OcIn6tYXw?=
 =?us-ascii?Q?ky1OH0jENJe0qPgN9543fESkZw3lpsaP5kznS8frVzMi2cYU3FSmJFWZ89/L?=
 =?us-ascii?Q?GeYLNI7nIrDnUNnXpkpWfQtvL6DcJXh9+xZq5Ra7HOebDwU4vxhVm+FPmW7p?=
 =?us-ascii?Q?3PQIn5xYIF20A0K1A5+n39yWo58yytivI2RPzTM99gln3Dc96vWCS1mjereu?=
 =?us-ascii?Q?hVE9zROctk/KD7eqeQBnHOe0oH/SF+bws1H89QvUv0hdMY8u6PZ6AoDOqJxc?=
 =?us-ascii?Q?vNJdtMtMHPwigw9/ovG6ONF9z/6WJ4cJMZfo/za5+cBSlooCqaPuohfeDgYT?=
 =?us-ascii?Q?rbPqxLB2BERJn4Ps1bP9rvJP2YbC7qdumIDt+KUJ5aWMHEld8J318QhOAlbh?=
 =?us-ascii?Q?OBtmLqorsrpNV3iG19nw+7TIH0GZ12oVTts9kiuCQSjrnI7CaWObo878lvp9?=
 =?us-ascii?Q?2rEpyXMEPjdGGsV3hgc1OcRN03FEXaylJZwhJFKYkhZ7a7JJAOQwxiBYpa1Z?=
 =?us-ascii?Q?JGBDJLAzSVlJ0e7G2ct0yjMtdWeXF+h99GazYXNRW8i4CcTQKOShxIMAQTg/?=
 =?us-ascii?Q?QP3Dh9+Joc6j4KSaVa6JOImI8Vbu4S05Np25TeMg781wUKZ3?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49af1bf9-fb74-4c99-adc7-08df50ad4825
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 19:48:47.9270 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hW3RBTk2tGbQAZ2LhLmw6tgBfNuK+aHlrPJerPiHOlJcaZydFo1seO2vrwWsDIfU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8455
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>+       igt_describe("Create and list many buffer and userptr objects");
>+       igt_subtest("many-mixed-bo")
>+               basic(dev, 1024, TEST_USERPTR);
>+
Could this be something more specific like
"Create and list 512 userptr and 512 GTT objects"?
With that changed, patch is

Reviewed-by: David Francis <David.Francis@amd.com>

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Friday, October 23, 2026 10:50 AM
To: igt-dev@lists.freedesktop.org
Cc: Francis, David; Tvrtko Ursulin
Subject: [PATCH i-g-t 03/10] tests/amd/gem_list_handles: Test the userptr f=
lag

Add a test case which creates a mix of normal and userptr buffer objects
so we can exercise the new AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR flag.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: David Francis <David.Francis@amd.com>
---
 tests/amdgpu/amd_list_handles.c | 59 ++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 12 deletions(-)

diff --git a/tests/amdgpu/amd_list_handles.c b/tests/amdgpu/amd_list_handle=
s.c
index 2c05e8fcdfed..b594ce4e984e 100644
--- a/tests/amdgpu/amd_list_handles.c
+++ b/tests/amdgpu/amd_list_handles.c
@@ -16,9 +16,12 @@
 #define TEST_FAULT   (1 << 1)
 #define TEST_TWOPASS (1 << 2)
 #define TEST_PROBE   (1 << 3)
+#define TEST_USERPTR (1 << 4)

 #define BUFFER_SIZE    4096

+#define __AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR      (1 << 1)
+
 static void
 basic(amdgpu_device_handle dev, unsigned int num_bos, unsigned int flags)
 {
@@ -29,17 +32,32 @@ basic(amdgpu_device_handle dev, unsigned int num_bos, u=
nsigned int flags)
        };
        int fd =3D amdgpu_device_get_fd(dev);
        amdgpu_bo_handle bo[num_bos];
+       void *userptr[num_bos];
+       long page_size;
        int i, ret;

        igt_assert_fd(fd);

+       page_size =3D sysconf(_SC_PAGESIZE);
+       igt_assert(page_size > 0);
+
        for (i =3D 0; i < num_bos; i++) {
-               struct amdgpu_bo_alloc_request alloc =3D {
-                       .alloc_size =3D BUFFER_SIZE,
-                       .preferred_heap =3D AMDGPU_GEM_DOMAIN_GTT,
-               };
+               if ((flags & TEST_USERPTR) && (i & 1)) {
+                       ret =3D posix_memalign(&userptr[i], page_size,
+                                            BUFFER_SIZE);
+                       igt_assert_eq(ret, 0);
+                       ret =3D amdgpu_create_bo_from_user_mem(dev,
+                                                            userptr[i],
+                                                            BUFFER_SIZE,
+                                                            &bo[i]);
+               } else {
+                       struct amdgpu_bo_alloc_request alloc =3D {
+                               .alloc_size =3D BUFFER_SIZE,
+                               .preferred_heap =3D AMDGPU_GEM_DOMAIN_GTT,
+                       };

-               ret =3D amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+                       ret =3D amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+               }
                igt_assert_eq(ret, 0);
        }

@@ -77,6 +95,7 @@ basic(amdgpu_device_handle dev, unsigned int num_bos, uns=
igned int flags)

        for (i =3D 0; i < num_bos; i++) {
                struct drm_amdgpu_gem_list_handles_entry *e =3D &entry[i];
+               bool is_userptr =3D (flags & TEST_USERPTR) && (i & 1);
                uint32_t handle;

                ret =3D amdgpu_bo_export(bo[i],
@@ -85,18 +104,30 @@ basic(amdgpu_device_handle dev, unsigned int num_bos, =
unsigned int flags)
                igt_assert_eq(ret, 0);
                igt_assert_eq(e->gem_handle, handle);

-               igt_assert_eq(e->flags, 0);
+               if (is_userptr) {
+                       igt_assert_eq(e->flags, __AMDGPU_GEM_LIST_HANDLES_F=
LAG_IS_USERPTR);
+                       igt_assert_eq(e->alloc_flags,
+                                     AMDGPU_GEM_USERPTR_ANONONLY |
+                                     AMDGPU_GEM_USERPTR_VALIDATE |
+                                     AMDGPU_GEM_USERPTR_REGISTER);
+                       igt_assert_eq(e->alignment, (uint64_t)userptr[i]);
+               } else {
+                       igt_assert_eq(e->flags, 0);
+                       igt_assert_eq(e->preferred_domains, AMDGPU_GEM_DOMA=
IN_GTT);
+                       igt_assert_eq(e->alloc_flags,
+                                     AMDGPU_GEM_CREATE_VRAM_CLEARED |
+                                     AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEAS=
E);
+                       igt_assert_eq(e->alignment, 0);
+               }
                igt_assert_eq(e->size, BUFFER_SIZE);
-               igt_assert_eq(e->preferred_domains, AMDGPU_GEM_DOMAIN_GTT);
-               igt_assert_eq(e->alloc_flags,
-                             AMDGPU_GEM_CREATE_VRAM_CLEARED |
-                             AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE);
-               igt_assert_eq(e->alignment, 0);
        }

 out:
-       for (i =3D 0; i < num_bos; i++)
+       for (i =3D 0; i < num_bos; i++) {
                amdgpu_bo_free(bo[i]);
+               if ((flags & TEST_USERPTR) && (i & 1))
+                       free(userptr[i]);
+       }
 }

 int igt_main()
@@ -134,6 +165,10 @@ int igt_main()
        igt_subtest("many-bo")
                basic(dev, 1024, 0);

+       igt_describe("Create and list many buffer and userptr objects");
+       igt_subtest("many-mixed-bo")
+               basic(dev, 1024, TEST_USERPTR);
+
        igt_describe("Create and list many buffer objects in two-pass mode"=
);
        igt_subtest("many-bo-two-pass")
                basic(dev, 16, TEST_TWOPASS);
--
2.56.0


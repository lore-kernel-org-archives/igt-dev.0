Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0E8606A333
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lL2q2wAp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70AE310E440;
	Tue,  1 Dec 2026 21:53:39 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCB8010EA9A
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 21:50:42 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9210bbc04abso231253906d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 13:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796161842; x=1796766642;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J4RrkUVEfrkG5+nNxZjqByooxXimBhXrNDztIBshM/0=;
 b=lL2q2wApq2NZCDFzJte8NmCj7F1G7i9uZSpw/VLug7PIOeCqBFJwJmDpTYSUrtw1Pg
 aMgcu2Wp9WgVncMxlhhL5+uM7UOzFPxYzBBdUwbNY26aaB3+fqo3ujRtQVcULpCtd25G
 il92d1FCysIJNG2MrlA6vCAYRxihg/PMoloWc4YJQX+rT74wKmII8sPYctIGOWl24/tE
 /Ol9BJLV0M+fxsmtsXhb6MF4Kn8x6BOLscJJBYbGONeQvMPNC5pCaDsdqopmzVU4b686
 kif1PWCuOXU9Ueyyj5hyg0qBd4M4hX69exyMOZIArzWkHjG2fAxEYJnPDH5Vd7A6ty9B
 /Iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161842; x=1796766642;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J4RrkUVEfrkG5+nNxZjqByooxXimBhXrNDztIBshM/0=;
 b=QAhEBKnnma+5CzEhLBwGzc+iYtNU47dmEruVxKIIT76GguzyZNrFmmt7BU0cqlc8Rg
 bDzpX+Qr628RFWAnC+jksWw7n4Mcwlxdrrof4JsC/QgyIF6gqVL58lTpChvyJGQy3PsA
 ESKRRhTUt62/Q0KeNy+1gQdEL/165WzbTjmmq5QDCoF5fPBA/fC412fSkfEL6YI4RAv0
 yYp7+6k0DgQAoMoerTzoSxkaShKqkHnWEl+3TERx5a5XZ5G9eV4jB+90+VqlEi8F+4fT
 x/KG848ofuppEBx8Bzp5tfdpjH9FlDSmrOvrtGasbRGfivZ0r+FOs45UXblsw5Xfhst4
 m1sA==
X-Gm-Message-State: APuU4Z+wp9sLrLhMe5dzUGEEOX9bYuUSW2s5OWNnblD9SccfeM6UEVvo
 45ETnvAzN5DcMXQdXCabS0XG7GybVtoAOroiTb/Llo1/9E0XmyqMvftilMMH2wptctE1QNJUrvH
 OQ7qzgnG1AWTLQOaNiqxv3SUi7XgdVZSH1cXDejZN6+HzUlOb+Z30pRvrwC5lqBfZgHr/iY5vsK
 5N+/X51ZcEshGP3AS19pCJBpUPVv/CeQawyaUnl54BYvxnsnZdaEdl8ObD
X-Received: from qvsr1.prod.google.com ([2002:a05:6214:10c1:b0:921:c28e:1776])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:6206:b0:91c:52f2:b469 with SMTP id
 6a1803df08f44-92134aae832mr523330326d6.15.1796161841316; 
 Tue, 01 Dec 2026 13:50:41 -0800 (PST)
Date: Tue,  1 Dec 2026 16:50:37 -0500
In-Reply-To: <20261201215037.3329830-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201215037.3329830-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201215037.3329830-3-gildekel@google.com>
Subject: [PATCH i-g-t v3 2/2] lib/igt_kms: Reset connector Colorspace
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>, Melissa Wen <mwen@igalia.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igt_display_reset() leaves the connector Colorspace property alone, so
tests inherit whatever the previous KMS client set. After a compositor
that drove an HDR eDP panel exits, the connector can stay at
BT2020_RGB. The next test then sends BT.2020 colorimetry to the sink
while it renders plain sRGB content.

Track Colorspace as IGT_CONNECTOR_COLORSPACE and set it back to
"Default" in igt_output_reset(), next to HDR_OUTPUT_METADATA. Use
igt_output_try_prop_enum() so a driver whose enum lacks "Default" can't
abort the reset.

Cc: Melissa Wen <mwen@igalia.com>
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Gil Dekel <gildekel@google.com>
---

Notes:
    v3: No code changes; rebased on master and added Kamil to Cc.
    v2: No changes.

 lib/igt_kms.c | 6 ++++++
 lib/igt_kms.h | 1 +
 2 files changed, 7 insertions(+)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index b88c33d99..d554d42e9 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -759,6 +759,7 @@ const char * const igt_connector_prop_names[IGT_NUM_CONNECTOR_PROPS] = {
 	[IGT_CONNECTOR_WRITEBACK_FB_ID] = "WRITEBACK_FB_ID",
 	[IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR] = "WRITEBACK_OUT_FENCE_PTR",
 	[IGT_CONNECTOR_DITHERING_MODE] = "dithering mode",
+	[IGT_CONNECTOR_COLORSPACE] = "Colorspace",
 };
 
 const char * const igt_rotation_names[] = {
@@ -2779,6 +2780,10 @@ static void igt_output_reset(igt_output_t *output)
 	if (igt_output_has_prop(output, IGT_CONNECTOR_DITHERING_MODE))
 		igt_output_set_prop_enum(output, IGT_CONNECTOR_DITHERING_MODE,
 					 "off");
+
+	if (igt_output_has_prop(output, IGT_CONNECTOR_COLORSPACE))
+		igt_output_try_prop_enum(output, IGT_CONNECTOR_COLORSPACE,
+					 "Default");
 }
 
 /**
@@ -2794,6 +2799,7 @@ static void igt_output_reset(igt_output_t *output)
  *   %IGT_CONNECTOR_CONTENT_PROTECTION (if applicable)
  *   %IGT_CONNECTOR_HDR_OUTPUT_METADATA (if applicable)
  * - %IGT_CONNECTOR_DITHERING_MODE (if applicable)
+ * - %IGT_CONNECTOR_COLORSPACE (if applicable)
  * - igt_output_override_mode() to default.
  *
  * For pipes:
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 29a4e96fc..eee56f21d 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -203,6 +203,7 @@ enum igt_atomic_connector_properties {
        IGT_CONNECTOR_WRITEBACK_FB_ID,
        IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR,
        IGT_CONNECTOR_DITHERING_MODE,
+	IGT_CONNECTOR_COLORSPACE,
        IGT_NUM_CONNECTOR_PROPS
 };
 
-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display


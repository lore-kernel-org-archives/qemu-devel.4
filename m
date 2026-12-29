Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1A3606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 00:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb0ypujX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiKqN-0000t8-VS; Mon, 28 Dec 2026 19:13:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiKqJ-0000sr-P0
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 19:13:32 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiKqI-0004CL-44
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 19:13:31 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso3308405f8f.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 16:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798503207; x=1799108007; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sfpxNmzBGrT31Y5Z0mrTHgbJ5VWg8fhD18mD+i3kBOg=;
 b=Qb0ypujXHNeR1F7ajCSIBHJTDlI3A1Wp0FvMOBcx8cjssDimxk5S20MAJktp2lXXJM
 bSUdYIXt/Rpmv9cPVcZd9oMAsU3A/SIdLB38qR1sTIyyB0q5qxy4a3Vful0NMwJxb7Um
 xMksE4j+HWDO1g9Q7C4FNrZ56GBfjt8472sMPshrO42IA2krq6SB1BwtFxvNxD+eH60a
 C+faKHTBZPgGXgOTisPIideMV8cOu8OmfYAFpD72/Rbq5w4XmFgSd61fVNPTHD19/cUX
 G3yo77sGlJswbAm1qlu6HyPf5Q2HZ2lbb9960riKdB8Y2m9rHXnhb3lWENOyT5rALAaY
 GpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798503207; x=1799108007;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sfpxNmzBGrT31Y5Z0mrTHgbJ5VWg8fhD18mD+i3kBOg=;
 b=snnNBMWc4R+EVt0kVkkwCr+s+NmklYBBUYr3Oxz1ZN5b0Poy79zFpbNgAjXrCZgPlY
 4Z8EiMGMZpjwQOrhVaRiYQR82yAbVLb0TqeiblkjqRDzMyWgDY46O8R6IhYTQPniWZ3d
 bLLYAKE+uif4ncKya5iArbkx7/Fg9xZjDPTxx+ZPq9blurT5ziCAUgW1I8hDP114QIvH
 ZQY/Ip/wHBLHFtHqESI5+HCXWmCiVJTnyV70kgyEkwC8+qe8PRT3eo2M++EDI8BA+e6F
 p0Po6NE8MegYAay0a20St8Hx/v/Tb/lGEuQb0EY/CX5Lptbn0iz1KU3AzytyYPO2UAha
 YLgg==
X-Gm-Message-State: AB4q+uHRZOAzAp+lAqw0djjberFsRUo+2g4+kUeJUZWf4LN4HjyEBQlT
 iIaGXnLh6pHmHJtI/Ml8ynZhbK3tcKt3ksLwMTFyiiQ487St+B6cH7dG
X-Gm-Gg: AZFdTZdXNmc6FdMufTLD7VZGuKbhXdLBh36eQp5Pt0L6t6NOWN57kYr2dy9IOKQyoN9
 4PJx+COH7YBoMYAfajycGuzXzTBRv7S0x9eIofhYIKDLeBDKh6RRKrXY8N4V/+z7trhtgPCvhf/
 HnjrWIs6q/47rNJ5YcHv3hQbfcnaaFi+aO7UOtjCMF5hYA4s5Wg3i0F43H2hhQaogVTs8WneNsa
 24eMki5JMlI22N9Us+1mSFPdLssT91y60QK8OohXSXqyvNOI9QGV/XsXfMq9/Lsp1SWqsTT85Hk
 sWZkMUy6RfYmSrZ1yujYri7dl9R68hp57Fom2suOOIl04qTR2GasgA0zhiBmZ/y8I8lmaaqGy4y
 QtRPWXexsKtVx4tzqJ8ePgltUqfyCyZ6nuMnDwSZiSlr32dM+T13WhEDOxd11BTzg051z9exD0x
 9Vk81+y6NT9VXVGrnQqJa8jCCPHMfxlXQMEm4f2r7Qaj8fxtRYuIq+/tdsD1tb2X+zbXbI+YWD8
 K7ULzLoC0Qa8SvqIGjSUJh7pAlC8sYi8kx/GwfNxtJDzINTXUuu7mStJ11kFVFy/pXJoUnops6g
 77eqUMGqAFOi3tZ9q2jCPQL1kyIL/XfWBAPO0nu80Z98nelP6NjVgNFvlHvbG2AiJ/yaoSZ0voW
 VNUglRjus42IOxtIbpd+jJvXJclviE0nr/04qer1ih1NVbgWKIkJ1VmjLW5K6e1E4iz26XWdvpd
 x33kzR
X-Received: by 2002:a05:6000:2683:b0:4f1:5b80:826a with SMTP id
 ffacd0b85a97d-4f15b808545mr17779857f8f.0.1798503207437; 
 Mon, 28 Dec 2026 16:13:27 -0800 (PST)
Received: from tim-m2.local
 (dynamic-2a02-3100-5f6a-cf00-31be-5075-d821-02b1.310.pool.telefonica.de.
 [2a02:3100:5f6a:cf00:31be:5075:d821:2b1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13e2bfac3sm37540603f8f.39.2026.12.28.16.13.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 16:13:25 -0800 (PST)
From: Tim Pambor <timpambor@gmail.com>
Date: Tue, 29 Dec 2026 01:13:12 +0100
Subject: [PATCH 1/2] qapi: split parsing out of qobject_input_visitor_new_str()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-modern-nic-v1-1-f5ebe653144c@gmail.com>
References: <20261229-modern-nic-v1-0-f5ebe653144c@gmail.com>
In-Reply-To: <20261229-modern-nic-v1-0-f5ebe653144c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>, 
 Michael Roth <michael.roth@amd.com>, Jason Wang <jasowangio@gmail.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Tim Pambor <timpambor@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=timpambor@gmail.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the string parsing into qobject_input_parse_str(), so that callers
can modify the QDict before visiting it. No functional change.

Signed-off-by: Tim Pambor <timpambor@gmail.com>
---
 include/qapi/qobject-input-visitor.h | 16 ++++++++++++++
 qapi/qobject-input-visitor.c         | 42 ++++++++++++++++++++++--------------
 2 files changed, 42 insertions(+), 16 deletions(-)

diff --git a/include/qapi/qobject-input-visitor.h b/include/qapi/qobject-input-visitor.h
index 95985e25e5..4e293fdee8 100644
--- a/include/qapi/qobject-input-visitor.h
+++ b/include/qapi/qobject-input-visitor.h
@@ -67,6 +67,22 @@ Visitor *qobject_input_visitor_new(QObject *obj);
  */
 Visitor *qobject_input_visitor_new_keyval(QObject *obj);
 
+/*
+ * Parse @str into a QDict.
+ *
+ * If @str looks like JSON, parse it as JSON, else as KEY=VALUE,...
+ * @implied_key applies to KEY=VALUE, and works as in keyval_parse().
+ * On failure, store an error through @errp and return NULL.
+ * On success, return the QDict, and store in *@is_json which syntax was
+ * used: visit the QDict with qobject_input_visitor_new() if it is true,
+ * else with qobject_input_visitor_new_keyval().
+ *
+ * This is for callers that need to modify the QDict before visiting it.
+ * Others should use qobject_input_visitor_new_str().
+ */
+QDict *qobject_input_parse_str(const char *str, const char *implied_key,
+                               bool *is_json, Error **errp);
+
 /*
  * Create a QObject input visitor for parsing @str.
  *
diff --git a/qapi/qobject-input-visitor.c b/qapi/qobject-input-visitor.c
index 17d91746d3..109a509a13 100644
--- a/qapi/qobject-input-visitor.c
+++ b/qapi/qobject-input-visitor.c
@@ -746,30 +746,40 @@ Visitor *qobject_input_visitor_new_keyval(QObject *obj)
     return &v->visitor;
 }
 
+QDict *qobject_input_parse_str(const char *str, const char *implied_key,
+                               bool *is_json, Error **errp)
+{
+    QObject *obj;
+    QDict *args;
+
+    *is_json = str[0] == '{';
+    if (!*is_json) {
+        return keyval_parse(str, implied_key, NULL, errp);
+    }
+
+    obj = qobject_from_json(str, errp);
+    if (!obj) {
+        return NULL;
+    }
+    args = qobject_to(QDict, obj);
+    assert(args);
+    return args;
+}
+
 Visitor *qobject_input_visitor_new_str(const char *str,
                                        const char *implied_key,
                                        Error **errp)
 {
-    bool is_json = str[0] == '{';
-    QObject *obj;
+    bool is_json;
     QDict *args;
     Visitor *v;
 
-    if (is_json) {
-        obj = qobject_from_json(str, errp);
-        if (!obj) {
-            return NULL;
-        }
-        args = qobject_to(QDict, obj);
-        assert(args);
-        v = qobject_input_visitor_new(QOBJECT(args));
-    } else {
-        args = keyval_parse(str, implied_key, NULL, errp);
-        if (!args) {
-            return NULL;
-        }
-        v = qobject_input_visitor_new_keyval(QOBJECT(args));
+    args = qobject_input_parse_str(str, implied_key, &is_json, errp);
+    if (!args) {
+        return NULL;
     }
+    v = is_json ? qobject_input_visitor_new(QOBJECT(args))
+                : qobject_input_visitor_new_keyval(QOBJECT(args));
     qobject_unref(args);
 
     return v;

-- 
2.55.0



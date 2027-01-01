Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE44606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BIBFSiuS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjeu-0007jf-93; Fri, 01 Jan 2027 15:55:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjen-0007iY-E6
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjek-0000yE-Jj
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836921;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Y8L4Ft1+bLWTSt6MC7Y9B9tdTcKy03JU0ZmHOrhyAHo=;
 b=BIBFSiuS5A4B7nuG4ZNenu9AvGwHPRad1iNmM/vLpK9ss2krSuo1kX3saTwGyfBlY5TB9K
 aPkofRggt0w1EajGrZnAVZ2cczjkRf3gadq9EC/4IdZy7vGAjDQQs9pKkEhYijSNH7Phqa
 fRrGuXED05dTMPNxr4b9NtC3YWwS2J0=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-168-2MZgNpTpMWG3pMZNhoQaaA-1; Fri,
 1 Jan 2027 20:55:19 +0000
X-MC-Unique: 2MZgNpTpMWG3pMZNhoQaaA-1
X-Mimecast-MFC-AGG-ID: 2MZgNpTpMWG3pMZNhoQaaA_1798836919
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BEA5A1800349; Fri,  1 Jan 2027 20:55:18 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C0582195608B; Fri,  1 Jan 2027 20:55:17 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 01/29] win32: use __USE_MINGW_SETJMP_NON_SEH instead of
 overriding setjmp/longjmp
Date: Fri,  1 Jan 2027 21:54:45 +0100
Message-ID: <20270101205514.2322866-2-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

QEMU needs setjmp/longjmp that never perform SEH stack unwinding, as
unwinding through generated code crashes. So far, os-win32.h redefined
setjmp (and longjmp on windows-arm64, using __mingw_longjmp) by hand,
and meson.build checked that __mingw_longjmp was available at link time.

mingw-w64 added __USE_MINGW_SETJMP_NON_SEH precisely for this use case
(added in 2023, in v11.0.0):
https://github.com/mingw-w64/mingw-w64/commit/ac7db0d3ff68276d932607a2d88a248572188a10

Define it in osdep.h, right before including setjmp.h, and drop our
own definitions and the configure check.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Link: https://lore.kernel.org/r/20261214205941.384193-1-pierrick.bouvier@oss.qualcomm.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 meson.build               | 21 ---------------------
 include/qemu/osdep.h      | 16 ++++++++++++++--
 include/system/os-win32.h | 30 ------------------------------
 3 files changed, 14 insertions(+), 53 deletions(-)

diff --git a/meson.build b/meson.build
index 54b9cafd127..1ecdaf4408e 100644
--- a/meson.build
+++ b/meson.build
@@ -3216,27 +3216,6 @@ if spice.found()
     cc.has_function('spice_qxl_gl_scanout2', dependencies: spice))
 endif
 
-if host_os == 'windows'
-  mingw_has_setjmp_longjmp = cc.links('''
-    #include <setjmp.h>
-    #include <stddef.h>
-    int main(void) {
-      /*
-       * __mingw_longjmp is not always declared in setjmp header, but may be
-       * available at link time, from libmingwex.a.
-       */
-      extern void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
-      jmp_buf env;
-      _setjmpex(env, NULL);
-      __mingw_longjmp(env, 0);
-    }
-  ''', name: 'mingw setjmp and longjmp')
-
-  if cpu == 'aarch64' and not mingw_has_setjmp_longjmp
-    error('mingw must provide setjmp/longjmp for windows-arm64')
-  endif
-endif
-
 # Detect if ConvertStringToBSTR has been defined in _com_util namespace
 if host_os == 'windows' and 'cpp' in all_languages
   has_convert_string_to_bstr = cxx.links('''
diff --git a/include/qemu/osdep.h b/include/qemu/osdep.h
index b5dbfc8a8ad..fe65bfc237a 100644
--- a/include/qemu/osdep.h
+++ b/include/qemu/osdep.h
@@ -127,8 +127,20 @@ QEMU_EXTERN_C int daemon(int, int);
 #include <sys/stat.h>
 #include <sys/time.h>
 #include <assert.h>
-/* setjmp must be declared before system/os-win32.h
- * because it is redefined there. */
+/*
+ * setjmp must be declared before system/os-win32.h
+ * because sigsetjmp is defined in terms of it there.
+ */
+#ifdef _WIN32
+/*
+ * setjmp/longjmp must not perform SEH stack unwinding, which crashes when
+ * jumping out of generated code (windows-arm64 longjmp always unwinds
+ * otherwise). This makes mingw setjmp.h use _setjmp/_setjmpex(buf, NULL)
+ * and __mingw_longjmp where needed.
+ * https://github.com/mingw-w64/mingw-w64/commit/ac7db0d3ff68276d932607a2d88a248572188a10
+ */
+#define __USE_MINGW_SETJMP_NON_SEH
+#endif
 #include <setjmp.h>
 #include <signal.h>
 
diff --git a/include/system/os-win32.h b/include/system/os-win32.h
index f3896763cdd..b914c894354 100644
--- a/include/system/os-win32.h
+++ b/include/system/os-win32.h
@@ -52,36 +52,6 @@ typedef struct sockaddr_un {
 extern "C" {
 #endif
 
-#if defined(__aarch64__)
-/*
- * On windows-arm64, setjmp is available in only one variant, and longjmp always
- * does stack unwinding. This crash with generated code.
- * Thus, we use another implementation of longjmp (not windows one), coming from
- * mingw, which never performs stack unwinding.
- *
- * mingw used to provide __mingw_setjmp, but it was removed in favor of
- * _setjmpex(env, NULL):
- * https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
- */
-#undef setjmp
-#undef longjmp
-/*
- * __mingw_longjmp is not always declared in setjmp.h, but it is defined in
- * libmingwex.a, which gets linked automatically.
- */
-void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
-#define setjmp(env) _setjmpex(env, NULL)
-#define longjmp(env, val) __mingw_longjmp(env, val)
-#elif defined(_WIN64)
-/*
- * On windows-x64, setjmp is implemented by _setjmp which needs a second parameter.
- * If this parameter is NULL, longjump does no stack unwinding.
- * That is what we need for QEMU. Passing the value of register rsp (default)
- * lets longjmp try a stack unwinding which will crash with generated code.
- */
-# undef setjmp
-# define setjmp(env) _setjmp(env, NULL)
-#endif /* __aarch64__ */
 /* QEMU uses sigsetjmp()/siglongjmp() as the portable way to specify
  * "longjmp and don't touch the signal masks". Since we know that the
  * savemask parameter will always be zero we can safely define these
-- 
2.98.0




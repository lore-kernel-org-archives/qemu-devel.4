Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C94A606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 12:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=code406.com header.i=@code406.com header.a=rsa-sha256 header.s=google header.b=M8bobCT6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjy37-0002R5-03; Sat, 02 Jan 2027 07:17:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <josh@code406.com>) id 1xjtny-0003qR-TM
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:45:42 -0500
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <josh@code406.com>) id 1xjtnu-0002rQ-G1
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 02:45:34 -0500
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso18823166c88.0
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 23:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=code406.com; s=google; t=1798875929; x=1799480729; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EzkOnCR3xU+h8fN6mgBkBUEezthYHx6nFWRw0x9DvGU=;
 b=M8bobCT6tvPIkv0loINi60kJqlMDBFJFN4kJWpjfm1dVxAEpUYxwHsMw9G3w5DxK5l
 A3s8D541cT10Ij8KF3ai0D2II2iDSHh7RAkxp/P8FPue3166o4wXAxbiKbX5h3W7gR9+
 8MUrVwDXmzAhGVy6q4aVPsiaE29U2bV6JceYk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798875929; x=1799480729;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EzkOnCR3xU+h8fN6mgBkBUEezthYHx6nFWRw0x9DvGU=;
 b=0eQirtuoGC6PMI0ss2YPNf0ENkT9IW/AfUum+z1IrY76WnVYHinMOcHsFoPOWjaOYa
 KZ0y1sBURXp1li0mrJwyi3PuVXSPminWVatpucwq0vzOUGpgi37Ok/yQlhc9hIjJNusH
 8WGNjpTHr+ESaMAT70xEmanFv2pGqjWMV0QSTqLqXQfVtwVElZ5LdVfBzbhOrkK+LFPl
 D5/EEQj5rRweV6WWb8uzcCwpxNIWx6Y/MbytkBbH/Bt0lRM1RrVIyoLL4kdwsSfoPlkA
 PoEa8Ysqogki8QrK+8SlWtP2BkvSolsME5LmWlN8Elz4OnIxXaayBP9oGtEQFO6hSKQh
 Iaeg==
X-Gm-Message-State: AB4q+uGaWp8SPBhtUulwCXlmjh237tJShWF6H0I2NhQohXV9YjSQcG2v
 42go5VrUO9UDi1Y2muO8TOUsp8bqkoDliVSoeK88J2gWch2GW/RqeG6u1pqe+W562u+IKnw0Awu
 uO3xAuMT7
X-Gm-Gg: AZFdTZcA2vQIWicNsnyeP4oDtYE710cKbPf+ardGvo72TKM4rPzMxf7mXrwquceb+vU
 o8z7cyAmDE43Gv98fA9LGt1gf0wxbisRcb0wAR3eez8lik5zreHwKjemdMA7v2q86zvswwsQ41M
 6FadsgsSWkXXRMFhHrft2qOf/17Sm8NanK9hJNfneK+yi1ZTqZshfuwiiycrGECIXziGBA3UW30
 ppwdob8KDb5PCw7ayFwE62WL46Dl/siG1mbK9L8z8YkE8/Y5gZU+6FspBU3DQGXwgSDuJ5o5X6J
 b6QdHMvqwTRcRk/hF4oGqAlhlBIch6VEWF4si+UUgeAZhB2I9KyVsZXxe4ZM/xtwpBDKdcJABBW
 Ol7mF8REOOHJKLRCZgDOLCrWwYjFtxU3pWv5f8CqlN9XaexCMK6SZ/RW+jZKhzX3j1KMKESvQoW
 +XVngu2wl5cx/keoEc08lG3scoS9RWsUzt7iNCXAGaSet51Y9r9kY4hoUPBZk3YNWfRvxLUigI4
 N0tFeqAM2iGRVurqEw88F37gbPo2apbdwFajF6qHwj2RNBPMVyvYt7kZWEYFRtMWnD/wRM0G3GF
 7U3po5g1u0AmK+7R+epIjSDE32+c32+U2fYjLOqZDB/yoW5PAkJeBu3JQtSIRSWYxKxXGCzVB5R
 cE1+DHnnM0caaoyXJIQpmbqEaesT+QWCXkFXSyQMLyKjb2QrR7RVGq8OrPg==
X-Received: by 2002:a05:701a:cc88:10b0:1c3:439b:ba1e with SMTP id
 a92af1059eb24-1c9b669b752mr32664953c88.5.1798875928822; 
 Fri, 01 Jan 2027 23:45:28 -0800 (PST)
Received: from rasputin.. ([2600:6c4e:640:100:146:1b02:f219:677c])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm118143699c88.3.2027.01.01.23.45.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 23:45:28 -0800 (PST)
From: Josh Snyder <josh@code406.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Josh Snyder <josh@code406.com>, qemu-stable@nongnu.org
Subject: [PATCH 1/2] aio-posix: submit re-armed fd monitors at the end of
 aio_poll()
Date: Fri,  1 Jan 2027 23:43:53 -0800
Message-ID: <20270102074355.59512-2-josh@code406.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102074355.59512-1-josh@code406.com>
References: <20270102074355.59512-1-josh@code406.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122e;
 envelope-from=josh@code406.com; helo=mail-dl1-x122e.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 TVD_FROM_1=0.999 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 02 Jan 2027 07:17:26 -0500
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TVD_FROM_1,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The main loop can sleep through aio_notify(), and so never run a BH that
another thread schedules, until some unrelated event wakes it.

fdmon-io_uring monitors each fd with a one-shot IORING_OP_POLL_ADD. When
one completes, process_cqe_aio_handler() queues an sqe to re-arm it, and
leaves the next wait or gsource_prepare() to submit that sqe. An IOThread
always gets there. But a vCPU thread that holds the BQL can also call
aio_poll() on the main loop's AioContext, while the main loop sleeps in
ppoll():

1. The monitor for ctx->notifier completes, which should wake ppoll().
2. The vCPU thread consumes that cqe first. ppoll() checks the ring fd
   again, finds nothing to read, and goes back to sleep.
3. aio_poll() returns with the re-arming sqe queued but not submitted.

Nothing monitors ctx->notifier from then on, so aio_notify() has no
effect. Step 2 is inferred from the code rather than traced.

OVMF guests with a TPM emulator hang at boot this way. OVMF writes its
variables to pflash, which does synchronous block I/O in the vCPU thread.
It then polls the TPM for a response that the thread pool has ready, but
whose completion BH never runs. With several such guests starting at once
on QEMU 11.2.0, 7 of 8 had not reached their boot loader after 14 seconds.
With this fix, all 8 had.

Submit the queued sqes before aio_poll() returns, if the AioContext
belongs to the main loop. Do that after running the handlers. An fd is
still readable until its handler clears it, so re-arming any earlier
would report it again, and call the handler with nothing to do.

Fixes: ded29e64c6f3 ("aio-posix: integrate fdmon into glib event loop")
Cc: qemu-stable@nongnu.org
AI-used-for: code, commit message
Signed-off-by: Josh Snyder <josh@code406.com>
---
 util/aio-posix.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/util/aio-posix.c b/util/aio-posix.c
index df1c213ce5..68702a9c25 100644
--- a/util/aio-posix.c
+++ b/util/aio-posix.c
@@ -751,6 +751,21 @@ bool aio_poll(AioContext *ctx, bool blocking)
         update_handler_poll_times(ctx, block_ns, dispatch_ns);
     }
 
+    /*
+     * With io_uring, each fd monitor that fired is now queued for re-arming,
+     * but not submitted.  An IOThread submits it the next time it waits.  But
+     * a vCPU thread can also get here, for the main loop's AioContexts, while
+     * the main loop sleeps in ppoll().  The main loop may stay asleep, because
+     * we have consumed the completions that would wake it.  Then nothing
+     * monitors ctx->notifier, and aio_notify() cannot wake it either.
+     *
+     * So submit now, as the main loop would.  Do it after the handlers have
+     * run, or an fd that they have yet to clear would fire again.
+     */
+    if (ctx == qemu_get_aio_context() || ctx == iohandler_get_aio_context()) {
+        ctx->fdmon_ops->gsource_prepare(ctx);
+    }
+
     qemu_lockcnt_dec(&ctx->list_lock);
 
     progress |= timerlistgroup_run_timers(&ctx->tlg);
-- 
2.43.0



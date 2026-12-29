Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F2D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wA905zLu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifQQ-0006DI-7x; Tue, 29 Dec 2026 17:12:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wahidzk0091@gmail.com>)
 id 1xif3V-0002HT-Eq
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:48:29 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wahidzk0091@gmail.com>)
 id 1xif3T-0007iB-Qi
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:48:29 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f7726a6457so30704185ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 13:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798580904; x=1799185704; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R2KZTrq7Jih0QSxgVzgOlZs3QZ1ZYEE1b9y3AzHQjIg=;
 b=wA905zLuVdvRVTkRna0lqzNC0A2oRVoh2hlA+g2SoMqmRN9fZlukeLyNzLgH0EZVhr
 ZhhTQz2wM6vZWN41oSrHstk6URRBE0LmHGj0A2IYtBozWMJuYUmOHECy1Q3m2lEv/9E0
 KKjhI9sUeUUZVdB2sqfqi9XYq4H1NVp9RgAibgZHl82gThvaagzW1k6gLqZldxMyoMa/
 ZyDN5OYeOw3cigVNwqxWoNOmtcMwQDy+MueDIP4iEEqmw6bDNBwkqvjsg2As3VZMBwqN
 xvqgJaEcctb9f5R1OhhOC2eOAV6KtN6SzW4tP79/zXQlVSlsn3sN9btPzWfIPen/1ZhL
 fPKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580904; x=1799185704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R2KZTrq7Jih0QSxgVzgOlZs3QZ1ZYEE1b9y3AzHQjIg=;
 b=ok5Ay6I+wD/6jLbhvLcXPGh0Mbl9VGaL/Cr1A6W7X/bPsouKWqWRj34TJRK8ljeojf
 tgJ05kC+zMYnif0/G1MpVS+kEPED+LqclcwuUWayZDmVFtKXlgXXvxqXvtwIoW8ikxTa
 C3BYuIREmFBjXnWCECeMsADMKLt7hvUOoDdIAoBKzS2xHMEaykikOhq0/2V8oEW0s4LK
 lqtF0zK8gNR6BdsYZK+Sdh0q/UZbk8jpikkJmV8fspkcivsZjbKY9oUKLUl4QXL7FNUh
 wYx9WP24RyXvK0wbOrwKETFpOYr7ErxgEeAaNOA8+iMLEz/XUn4krTs1AzfYOFXfaHmq
 0qFQ==
X-Gm-Message-State: AB4q+uHbItY71yWyThP1wnWGjzRph5Co0m+t1kGvQVIePfOX1BJSG/V+
 4yi7rGr9gE63xM9oyX7xyI4tuU1Z+IsfC1g4FHqyjUvDqIjMFl10hkRKfXXmdqbg5Vk=
X-Gm-Gg: AZFdTZcJ21pU0HJ0N0KW7hJbv9t614qTVn4vAtIUKpRt8auek90gW5oBZ3yz4DzIqDU
 PA0OxJ7jGqtCdsCjbgGLtQ/L2u0BXnTwM+wFmdfSd0H5vR29SvSDr/m3wd2a5svSFLhnhyB2SLJ
 L7NHSUvZ2fuVf7JRGnDXK5yALfNuMT0QZHs52lHIlIep71Z/MRbPTJn4+enTtlxexHCnbvyfFse
 Y0TR2Qk5GfZYfPb91dp97cygKrR0RGZsol8Zi98ATFBvdwlL9RfbGg8eHd80jKh6KMLP6STIf+J
 IqlT9sgIMfs3DMgx2zOiAknSzNUZxXjfyXy5QnK67eyz+bzXTw8RfzaalbcbLnOKM1FKA/5IL3q
 pMczcnHZC/PTYP8GhVt36/CQbRjI4PUD6SNuhIKPI6kKHrg+d+VsXpL0/GCUqNtF4wVJOaK1enC
 /2cX0XwEPGtcVUTrvlxSu4q+NDGV/HQzePFKYhmU7LHLwRT102omr4YS5uLH9MjRtB0ojn1GywX
 m0n9UG2MlJyHeymiDh39d/8JUxEyGclOzc+CRh+CIT4VPHn2RaPvI4UASQAtrwu4WUqvFNvkY+W
 SCKHKohcbxSKd+Isa1afilqsU8aeK3ewA4eC6ATWisukWIYkNyjOot+rAFO8uHmVYt5BQDIZzyi
 q26LAQqu2Bs6h
X-Received: by 2002:a17:902:728b:b0:2f3:ff05:ad67 with SMTP id
 d9443c01a7336-2f7722c9bf2mr151151485ad.30.1798580904349; 
 Tue, 29 Dec 2026 13:48:24 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm95958715ad.15.2026.12.29.13.48.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:48:24 -0800 (PST)
From: Abdul Wahid Khan <wahidzk0091@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	qemu_oss@crudebyte.com,
	groug@kaod.org
Subject: Re: [PATCH v3 1/8] hw/9pfs: make FID type assignment atomic across
 yields
Date: Wed, 30 Dec 2026 03:18:15 +0530
Message-ID: <20261229214815.3408874-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1af9b2a21d327b9ccd2d7e562170015837e43aa0.1798454312.git.qemu_oss@crudebyte.com>
References: <1af9b2a21d327b9ccd2d7e562170015837e43aa0.1798454312.git.qemu_oss@crudebyte.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=wahidzk0091@gmail.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 17:12:04 -0500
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Christian,

I tested v3 patch 1/8 against master (90f51020), with a debug print
added for each reply.

I sent three Tlopen requests on the same unopened FID (tags 2, 3 and 4)
without waiting for replies. I expected only one request to succeed.
However, tag 3 was rejected with -22 (EINVAL), while both tags 2 and 4
succeeded with normal replies (24).

DBG done tag 3 id 12 len -22
DBG done tag 2 id 12 len 24
DBG done tag 4 id 12 len 24

The issue appears to be that the rejected request jumps to `out:`, which
calls `v9fs_fid_type_unclaim()`. This clears the claim held by tag 2,
allowing tag 4 to claim the FID again.

The same pattern exists in `v9fs_open()`, `v9fs_lcreate()` and
`v9fs_create()`.

Separately, a longer test input intermittently triggers a segmentation
fault in `seekdir()`. The corresponding stack trace is included below.

==2==ERROR: AddressSanitizer: SEGV on unknown address 0x7dde00000012 (pc 0x7f0e1d903299 bp 0x7dde0000000e sp 0x7b0defbffb00 T5)
==2==The signal is caused by a WRITE memory access.
    #0 0x7f0e1d903299 in seekdir (/usr/lib/libc.so.6+0x103299) 
    #1 0x56269eb665e0 in do_readdir_many codir.c
    #2 0x56269eb6618b in v9fs_co_readdir_many (/home/anon/qemu-fuzz/build/qemu-fuzz-v3+0x15d518b) 
    #3 0x56269eb61991 in v9fs_do_readdir 9p.c
    #4 0x56269eb4eea7 in v9fs_readdir 9p.c
    #5 0x56269fe506af in coroutine_trampoline coroutine-ucontext.c
    #6 0x7f0e1d8698af  (/usr/lib/libc.so.6+0x698af)

For transparency, I identified this issue with the assistance of an AI
tool and reproduced it through testing.

Regards,
Abdul Wahid Khan


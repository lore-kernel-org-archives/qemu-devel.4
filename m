Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E470606A320
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Shiw1c7U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgxAz-0005Rb-HI; Thu, 24 Dec 2026 23:45:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgxAy-0005RI-1h
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 23:45:08 -0500
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgxAu-0007eg-U6
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 23:45:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798173895;
 bh=nXmZYHcc9s46YWdGmxHeaaDiuSI4Kv08DaYUgyufBpU=;
 h=From:To:Cc:Subject:Date;
 b=Shiw1c7UeoUiDoeYUpoaikshJH1RSBCneNdfCEGDVF2iN2zR1Rx5/mmI9v94djo7s
 glEDU9DBjJ3JL9l1jTfqFMOss9R6eEjB9zLweeaBkCQjov5lhve4O64RMlx19aF4ce
 S9Y9pI+6gZFp962aW4cTSgDNpxbrm5EF6x7wbNAQ=
Received: from DESKTOP-LFLATRH.localdomain ([113.72.18.103])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id B2A8BA99; Fri, 25 Dec 2026 12:44:42 +0800
X-QQ-mid: xmsmtpt1798173882tu4fvx90b
Message-ID: <tencent_EA13567E37958707A6D223E7961AAFEE6506@qq.com>
X-QQ-XMAILINFO: MnyA3vAndR/VulSgdv2NAbp5IJgitZUk63BKZ9jWu1IjvjyMnTwZ/lcLsS2JNM
 QEIs8mvkEvzffI4aUsye5/aueDN/+r/H1js+qc1wyIbAFISXCaVFN1C+8CEUp0Ldm8mhaDWltIvL
 j/IMAfkZks8tSBg7q34MU5flSMZZsZ0+aUVlS40qlVJBsyA5pnpCi5xY4o/1Ksc5DfBqlhX7wYre
 BsOr357NNLhe4NTbkByEG89YxE2Rt1YSQEWpIBOg85WRYg+SZfwk0/uQyQ+AoccyVU23aLnwrdJC
 oa6Ymk3ko05hKD/AtQBzDKUt1fGYjPRr0awFyBQbK6nzrHSkmdEM3ayTPfiTwwS5Ntfre5/MKH4X
 IdHQ1pkKpxiTsqsnkOwr8jxHP6wOgvZnR/3Pyyh3NE4Lr7c7v8+YAAMxHHAR22H/ttS3uDEbaICp
 k5n0g2b4FBcTNBFemwJIpnu505LR1I6J18VbPZwRzuCb9xZ7YYEjQPQtm/u9Pn9p/bvq88LjrPEI
 3Ae75x/2OusFuM6b0D3pppjyt74IH9g7sTHxQ8U5xWOuIhdvfgAiHVCpBId8rCaLctiH85F6itso
 XtlN3PSjR1n8OqqK396x+OFjUV8umBe4Q0lAF13dhDe/sUc9oYY4wwZyM/QIIIQ3RgxZ+4mvXt+X
 hwJAsIpgCyvbqx+Vojp9qRqPhYLdjThYRjTLAdpQLaSp5Cy14E+daDCtYpeCnaENWeBeWLiiAMuX
 1Fe+rYC81mJmw7IzA6XExkihwIqpazPigBLxNi6UGbxu6mraUVSVg1af1O6cpNCBPV4nbxAZadXX
 YpY8aVuIkrQPd1mRIBied5z0MeEmFEMl4czx47/eWPehheqF0LiNCrcGQRJmS7DBG1apIyJZNyaT
 kWMcBBnxRS/Xo0SndGr7cNDfF1hKzVUbe5Wz/IN7Mtk/AX7awdqFf9bAhPlb6wkZgX9tUa04ID/B
 F2vFhwEVAMEmcFudPQnITwa3K483rz0274SRJIGLJj3mtHTD/Pp43Qa65UOdmdzM+ZlTrJTPrnSC
 uKIsXlaE5o7p3R+JauZ13TDoDxvO54zJLUarIqS7qiUfbgb9pXUxgjprxLOnBrs0v37QtoPNRhli
 +E9HwK1gllghFzx/ZK2mOSZJGtl6+T9vof1FRMGn6ZH4O9APrugGvluH4jIRhHHcsjfTB7kH8eCn
 T3Dp8mbs9z6wtmDm4sawGu4COq
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Mig Yang <temashking@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Chao Liu <chao.liu.zevorn@gmail.com>,
 Bin Meng <bin.meng@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>, Mig Yang <temashking@foxmail.com>
Subject: [PATCH 0/2] util/main-loop: fix missed main-loop wakeups during
 aio_poll()
Date: Fri, 25 Dec 2026 12:44:36 +0800
X-OQ-MSGID: <cover.1798167501.git.temashking@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.137;
 envelope-from=temashking@foxmail.com; helo=out162-62-57-137.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HELO_STATIC_HOST=-0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes a lost main-loop wakeup bug that can
deadlock TCG guests performing synchronous block I/O (such as SD card
reads/writes via hw/sd/sd.c) while waiting on one-shot timers (such as
the ARM Generic Timer).

When the main thread drops the BQL in os_host_main_loop_wait() after
glib_pollfds_fill() computes an INT64_MAX timeout (clamped to
INT32_MAX seconds in qemu_poll_ns()), a vCPU thread can rearm a timer
via qemu_notify_event() and immediately enter
aio_poll(qemu_aio_context, true) for synchronous blk_pread()/blk_pwrite().
Because qemu_notify_bh is currently attached to qemu_aio_context, the
vCPU thread dispatches qemu_notify_bh and clears
qemu_aio_context->notifier without running main_loop_tlg, leaving the
main thread sleeping in ppoll() indefinitely until an external fd event
(such as serial input) arrives.

Patch 1 moves qemu_notify_bh onto iohandler_ctx (which is polled by
main_loop_wait() via g_main_context_default() and explicitly excluded
from aio_poll(qemu_aio_context, ...)).
Patch 2 adds a deterministic regression test in tests/unit/test-aio.c
covering both pre-prepare and post-prepare/query states.

Testing:
- Before patch 1, the new /aio-gsource/notify-event/aio-poll unit test
  fails deterministically; with patch 1 applied, the full unit suite
  passes (meson test --suite unit: 107 ok, 0 fail, 3 skipped).
- With a freestanding AArch64 guest on `qemu-system-aarch64 -M raspi3b
  -nic none -drive file=sd.img,if=sd,format=raw` doing 2000 rounds of
  1 ms ARM Generic Timer WFI -> SDHCI CMD24/CMD17:
  * Before patch 1: 9/10 runs hung in ppoll(tv_sec=2147483647) with all
    eventfd-count == 0 (3/5 with -accel tcg,thread=single); sending
    1 byte on serial immediately broke ppoll() and resumed progress.
  * After patch 1: 10/10 runs passed on upstream master (and 20/20
    default TCG + 5/5 single-threaded TCG on 11.1.0), 0 hangs.

Mig Yang (2):
  util/main-loop: schedule qemu_notify_bh on iohandler_ctx
  tests/unit/test-aio: test qemu_notify_event() vs aio_poll()

 tests/unit/test-aio.c | 53 +++++++++++++++++++++++++++++++++++++++++++
 util/main-loop.c      |  5 ++--
 2 files changed, 56 insertions(+), 2 deletions(-)

-- 
2.43.0



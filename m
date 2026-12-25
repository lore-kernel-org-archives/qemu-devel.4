Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8FB606A31F
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=WcnRlxI6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgx7A-00045I-7N; Thu, 24 Dec 2026 23:41:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgwK2-0001yh-1R
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 22:50:26 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <temashking@foxmail.com>)
 id 1xgwJw-0006QY-JR
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 22:50:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798170610;
 bh=nXmZYHcc9s46YWdGmxHeaaDiuSI4Kv08DaYUgyufBpU=;
 h=From:To:Cc:Subject:Date;
 b=WcnRlxI6pdV7MThb6W5RjZRkGkalfidvz+kN6I8p2n8GgMuJH9KLxqMK+whgmOCs7
 nyJCw2QQY0yXvW1vSEZr/7oicSkAivqKk1S4b0QusKk9u5fBlYOu+85+TpFXqUEF6i
 EkXSwy+Y7zhcw8+RMIf1vgBOjWitfoNW330iQqZY=
Received: from DESKTOP-LFLATRH.localdomain ([113.72.18.103])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id C2587E5D; Fri, 25 Dec 2026 11:48:37 +0800
X-QQ-mid: xmsmtpt1798170517txsrvd3b1
Message-ID: <tencent_2A1B966AF78FC735A6D6A3F8161EEFC32506@qq.com>
X-QQ-XMAILINFO: NgHXPu8ibN06o+2I0c7+wwsb6o+nFPX16OovRR6NLlBfKB1QteUiixAv78XJ8J
 Qkjw6rIRQAfUJWgWPRGLeQe4+fqYPBswcFSTd63Pt+Ulta7TbcXD/eIsIK6oNEtxqXCFdawsCL/+
 Bh8PbGB4SPHdDgVccy2JH5wkCZNpx6reTS2dBFDJ92lQQ/eXm4KWdwIKTlL93+3ejBxCpnju1qrl
 IqvHbtFzrYgZVltrFfgnn5EOE97P1Oy9negEUzPRft+IjuWJKEr9FkVzIou8lpne8/edw60NDvBz
 3YQ0uCbAUSzkbN+3yFTE6Sy05/24jNIxC7wvXqYKTyzT2L4pqRaeKf3sJBR5B7i97sewD0D+Fcps
 jZJ6+dQtQONROvTO/XsCWHUgNkwJfpkIGKXmnahtpEfG1Qev1LLTBcGxz6HGu+XCLMPHABhia/HX
 SRl7gUdd1kQkFamFw5cOn285Y8YHhk9kNkPnVUWjQFwKUGkMLQBIUxkE7gyK8i1KoZV3XKy70wuT
 6nA+hU1aT7YrnIuM3xlDVRk2/wQPPJCfgmp2v84wmL+tMcq7k4sSmfuNKXSYh+QKDNLKSQZs4qPr
 h97YrwtG3XPDMgXbcj6IYxZkEBCr+LlEUeXYaTNTkOgt1KQbjA/H/MeuSlOQUagoLN/vyhdzm5n2
 rOOhQeTXztEt6UMllS/ZPdn+M/OcKqmGs+D0zyzOm9HseAH9/AAS+wfqLfNiKoO5Hj/mNHJ3LKZ7
 gC9jdQBf3td0DGPi8oq1DKvmMfzONlj41/V9AFTu9BYPUgYAJYGqjoo+DVHHQTxES/0O8qjijaeE
 fnoQugfS8CEsZI/nmEash/zpZy5eiqVyjncWt3mLI0jYEpvcwtOeQIOa+1L5zIxs9vF+z6o38rhc
 slV8UdxwpSKKAaqwSR8N5uPRJDBr/m9XVTJZ0rgNNNrk9NBbN4frEh1LTQ+lcLm4EnKCbedlVrx3
 S4UvkLD1NOgb7rSbYgEOSFjPqZEjDwghtSmhmQoNmeYQDn0LH5hUjOygguuP1Nkgti59vrHIfZ8c
 IuvcQEzyeeje4ShJGV2AIMN1K/8wAUTgWpMh4rl2cWe8g1UDK817KQnOeZFTRcyTcIz8dvyksbYz
 41o680sIo0lCaGm50oZ4TppYuewoS7U2WiByyazW9u8XTvS0CX2QvksdblG1/pcdpQD4PUa2lxQa
 d9AvzGN8lhD421FA==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Mig Yang <temashking@foxmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Chao Liu <chao.liu.zevorn@gmail.com>,
 Bin Meng <bin.meng@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>, Mig Yang <temashking@foxmail.com>
Subject: [PATCH 0/2] util/main-loop: fix missed main-loop wakeups during
 aio_poll()
Date: Fri, 25 Dec 2026 11:48:32 +0800
X-OQ-MSGID: <cover.1798167501.git.temashking@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.52;
 envelope-from=temashking@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 24 Dec 2026 23:41:02 -0500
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



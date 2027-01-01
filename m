Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3788A606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=IOhN1g91
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjRAa-0004yF-4c; Thu, 31 Dec 2026 20:11:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRAV-0004xx-EW; Thu, 31 Dec 2026 20:10:56 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjRAQ-00033v-LG; Thu, 31 Dec 2026 20:10:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798765838;
 bh=65R5AmENgRyUvmtA83nsBeNg8qht3qo7iH79tB/z29k=;
 h=From:To:Cc:Subject:Date;
 b=IOhN1g91T4OYsirCazbYjRxJioOYF06Xa54jn0GgfOISkBgISYIRQniF1jSBWvh+c
 ++2StpewJaG+hfz1UOIO9yUIHkBJIqjeYexU8WWWjkDZcNZ9W1FHz3HjsAAVj2n0ML
 2rM9SABbRx+y2totG6Nx+66PeAkXIvIv46X4jqG8=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 2A1844B4; Fri, 01 Jan 2027 09:10:33 +0800
X-QQ-mid: xmsmtpt1798765833tzv1aj03k
Message-ID: <tencent_A8C9AB259ADA1DB5CE278225E7C8345ABD08@qq.com>
X-QQ-XMAILINFO: M91SeYiYjPckRgJ1wZENiln6dCh7AwmitURkzu4ieF2EoTn3DdCcqc/36Yx33c
 RohnSeA0VERjyiARoS4Iw14nYWJT9dMfl9Re8DYeYMj2UXXB6OYYw9OzqrFPcpKrNiUi5tUoQtbY
 hDE+fawRuti8DI+Ln66JsRUdC6FJVni4zRMRWx2xTpkziRP1m9wtSnQeiFTo9Uyc8qAut1ls2YOx
 MCOTtMNPsOD1zP3IGdZpfGhPNABzKoBo6+dxZPPWARxkH/dkFtmBECwpHy/iF1zPagDhYtrz6wYA
 gNpAPdEHbinjjWzC9nyOE7rR62R9iWzRa1baLW6YgwQybdM+CEV+EGdSNYzCO91QYN/7Yy7HkBSQ
 ch4tDMAoxqOFPJOPcXX6kcDzB6qGcrx74i8FXJspi7Ua1ihmKdg9ZRpna1NJum9KgUQy//eE091d
 /nYP0VL6afGAQQf5DNiUp7Zs0o1aTtG+AQcLB2OSrG3j3eZMdZlGjI2d0/Y0hikDExqZe5EVzW9M
 hXPmy81GgCAfWVPl1R2QqFqOgu8Yd8o84vneqGJ1/mGWWspnk3ZIA2pZFtSi80xn5QUbmecq5TfF
 4Loq+I0+yKfaAJV6A3RgIYYXFUYTSdWWxEQRfemzthhIKdKB4r+5mdjjWyEfoZrY5rH15QKAtdyb
 Llbt1GdF2YbTxgDp4yUCTQpSKa3dSFQ/EnDWI400197uE9kYhEt1gTkt4zuFXma74mZUtMzealh/
 qNNHuSfSWiVG1fMXqofirYp5NB3DYGCEB9VlY+KIdCdR9mh0+FvjZzfFqjIbGa/Cvy3aa+AGV9iR
 U2+5mCWVZbaSApMT0Nm4Al5kwzI2WSuD7h5TDFCAh/Z868eqSkuILFDZE4kEz/ut4EzatBMdH38C
 +RhU6S4kWV7vbGxxnnGgo2uCM5SnlGJlNywAlZqALrP0N35OuUD0lNmUG3DvSKgPvdzGjTk7ec1S
 VzHZQ+D1qG1h0UKUlV42o/b2aW8YKxdW0Q8Ksm4XXs7SA8d/bVuw3U6e3NwgBNRnqnck3JJYSJXW
 1Jkf4eCLep6Mpu7TmADaHULTuIMhzoclypwWuWKkEiZJHEdV0chYgMueDoyoqhZFvuC4oxRjixn5
 MXvWw3EGIuSJOBcZcjUs9vM3C5/f7RMISdCIxsVsOA/U2UXCY=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: [PATCH 0/3] target/arm: Fix aborts when LDRD and MRRC write PC
Date: Thu, 31 Dec 2026 20:10:33 -0500
X-OQ-MSGID: <20270101011033.1006397-1-quintin.kong@foxmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.52;
 envelope-from=quintin.kong@foxmail.com; helo=xmbghk7.mail.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two QEMU aborts, for LDRD and MRRC when one of the
destination registers is PC. The Arm manual says that the result is
UNPREDICTABLE, but QEMU should not abort.

Both bugs have the same cause. Once an instruction has written PC, the
translator no longer knows the old PC value. If later translation needs
this value, the assertion `s->pc_save != -1' fails and QEMU aborts.

For other UNPREDICTABLE instructions, QEMU already raises an undefined
instruction exception, for example for LDRD with an odd first register.
This series does the same for these two cases.

Quintin Kong (3):
  target/arm: Reject LDRD (register) with PC as second destination
  target/arm: Reject MRRC with PC as a destination
  tests/tcg/arm: Test LDRD and MRRC with PC as a destination

 target/arm/tcg/translate.c   |  8 +++++++-
 tests/tcg/arm/load-pc-pair.c | 39 ++++++++++++++++++++++++++++++++++++
 tests/tcg/arm/meson.build    |  1 +
 3 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/arm/load-pc-pair.c

-- 
2.43.0



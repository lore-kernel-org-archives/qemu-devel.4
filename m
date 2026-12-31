Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5667B606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=H4hiTiZV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjKKa-0003T2-Od; Thu, 31 Dec 2026 12:52:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjKKX-0003ST-Fd; Thu, 31 Dec 2026 12:52:50 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <quintin.kong@foxmail.com>)
 id 1xjKKR-0000EG-GV; Thu, 31 Dec 2026 12:52:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1798739551;
 bh=9BPeLndK2STNGIXREP5jmqVXAlrcgr+bB/MuScu76Ho=;
 h=From:To:Cc:Subject:Date;
 b=H4hiTiZVhrKjLKL1EZ1/4hAC949NPSNPuq24ewvnAAeMcCl3XQx19eAoBUVT2VpyN
 6Z2XYtjTHrQCBv73w01YfjAqJmK0pHFeb3k4KeQOJaa1XTrq1diW8KepuaLQOXgQDg
 J8EV2JwJxd9yOD8/rgR3yChDrPAf+0/7JhkgtKQQ=
Received: from Dell265.tail216f96.ts.net ([198.137.20.39])
 by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
 id D1B3522A; Fri, 01 Jan 2027 01:52:27 +0800
X-QQ-mid: xmsmtpt1798739547telksoa9n
Message-ID: <tencent_CC631DACCEA98209E71E34DCBD93AB299A08@qq.com>
X-QQ-XMAILINFO: NT7dO8ok7FP26X30q4U1Cv5WKMnwyZbGonhGnqMaTRzWl7ClwfCFraKIDItDfq
 tgfv0gxOSBEmuemWXNpN5G+nGq1Kmts2UPnuoJeAEyyuVeMB2C5yDVPDakyXwjbf+uQyCX7teh5A
 TfIF6L9apsmoztA49iEPp8oHud26ibqAOQlsAL/9ZvtplqE0wghUbhi2vLWsIAAF//0a4Jhn2WU4
 WyYdYznG7RtXi47TUAg9H1jBjFxg4zpx7pRQmU1xHFmoodz2+08V1WXpgiNhLHBoOig6yhOsu4G5
 jG/MITTgoBa4xds2kzKm8PF3u8p/doo+ke6ziiJDC6j+8MxSv/xDZ6h0vACUpqg+pY3rnyGrsBep
 NQ3lNd//HHppFlOTWwtyYdk5dtwpZnNJ1ZnZCiYJ7ApzAJzc47/z7iK27Q78D9h9oHrKMgNsBNs2
 zi2xvaxpeJsH2p28tFWsbhipCZph0fdvHK3/S+CkhFlxm49YDvEIQCw3mQLgz6X1t8AjABO5ptqo
 18aEgnPzgvO7ksOuNKS8XRPh51JAA1iiKdXeIBgfql/Ie9+zITTvdgFxRG0i5mTtbFrNxWhSQy6z
 jA17lDMibRt+KMErQfQEIlEtcawTwHWsv/muKOtS4FYNcqfI9Hy2Y5rY6UoAyB/AKOODrKZTYmqQ
 adw8HTYcqifjZ4lQfi1DWEcwYRQ96p52ukNkPKIXhqMiFFdYETZHjlVm1Pc9dOwS7dA0RWX+4KhE
 mUVn2W5pYTuzg4LjnV20/6ew655g0XBX6kTof/iw7VECH56ALr+LocJjTUcNSZemt40R3gMXU84x
 B51iC1sr4eiJhoT3fB1urn6mqRc0X0K41QAWc/3UuNpy+KNQC99iBFj9zX+g/hTOuxOHo/4bAZHS
 86qXFQtVBNLScnyrajV16A9LmjLD1DH674qG7sHJehFkxRhMBCdrKDljDWAcZ2EFbmtC3qhGl+Kq
 ujqBxamNunVaSzQsK3/wSzOUY+Otk9zQMcWlzJp8Sr7uWMUJRxQp5Tm00G1OrHQKdjBT+79m5KDJ
 OCcgrErCfIqMi5Sfx61iluE0NU5hyX0LEuL57gVVEXGxRZY3ZsumZwemYV3EAdXxiNQeowoyuuro
 RjcZtI0fnlUMLRpp8oLJgpY0heUg==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Quintin Kong <quintin.kong@foxmail.com>
To: qemu-devel@nongnu.org,
	qemu-ppc@nongnu.org
Cc: npiggin@gmail.com,
	rathc@linux.ibm.com
Subject: [PATCH v2 0/2] target/ppc: Check CPU features for xxspltw and xxspltib
Date: Thu, 31 Dec 2026 12:52:26 -0500
X-OQ-MSGID: <20261231175226.217739-1-quintin.kong@foxmail.com>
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The instructions xxspltw and xxspltib abort QEMU on CPUs without VSX.
Patch 1 puts the missing checks back, and patch 2 adds a test.

Changes in v2:
- Split the fix and the test into two patches, as Chinmay asked. The
  code is the same. Thanks for the review.

v1: https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg06357.html

Quintin Kong (2):
  target/ppc: Check CPU features for xxspltw and xxspltib
  tests/tcg/ppc64: Test xxspltw and xxspltib without VSX

 target/ppc/translate/vsx-impl.c.inc |  3 +++
 tests/tcg/ppc64/meson.build         |  8 +++++++-
 tests/tcg/ppc64/vsx-splat-illegal.c | 40 +++++++++++++++++++++++++++++
 3 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/ppc64/vsx-splat-illegal.c



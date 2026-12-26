Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0296A606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 09:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=XE6471qo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhOCP-00030E-8J; Sat, 26 Dec 2026 04:36:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xhOCL-0002zr-OF; Sat, 26 Dec 2026 04:36:23 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xhOCJ-0003EK-Oe; Sat, 26 Dec 2026 04:36:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=xm64aMZ++fQVj/0k2OSEHuoLSU/q8nhbZBTQ25sLHkw=; b=XE6471qo4aF8mO5Olk42nLIYfH
 7wGaZ6gSMl79Of+TJ3dMMX37687kPRmCNDNzh4oJP6ATazRR+Iq7wa3bybmcb3N6ag7lu7R77CrZT
 HPQzhSTvprcaDYWrNEn7UV65A5Yb2Sox/ZOgaPARCsjPpvo5bYYdqYNabGgl0sm0h0z2e1BSXcUX6
 HljgM3opJ0bc6mod4gKcW2XLn2bNCgCHMLrgObEP0ofyMXNkkLgDPGvT5k+IcEbKmXMGSYnyG/EuM
 zHhroinD885t0IvzfmrKiZP5jWYUxi5tTGHraJWJdsVpm0EUVSWP5GJI6aysmaYS17C6zXkmDx6+P
 yorP+lR69/Ce4/Da4E5kpQXTGe1eUL+MabjXAOj/7O5peyrniP1OfQwUbhpp3/CdljGaUqqIGfY5j
 ddGxmnEBO6r5tzTC2aPZowUJTgm5g5DVapFGChdQLSefUPvVlbaNegYmMPNpYYD8ZxFhDkngfHf+n
 oYcqf8QmgoX8z7V3n+4Jrah8y7s3ybo4xk9Lpm6Ga8lCY/rS1tk+GmN/aNVv//UoPYJwdIVSy2+20
 0q2ljjzDxBtvOw4pApzknznQ8glmuEgOvJYI79odJokM83oSNMfbaflEU74BOHJxCiSgh0v95I2P3
 +pLnCA6sejoLZU+YYK7G7GNgdpEC8OYruSXDg/Fx8=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Greg Kurz <groug@kaod.org>,
 Fabiano Rosas <farosas@suse.de>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PULL 0/8] 9p queue 2026-12-23
Date: Sat, 26 Dec 2026 10:36:14 +0100
Message-ID: <6087754.DvuYhMxLoT@weasel>
In-Reply-To: <14f8c226-557f-4999-bf10-647724d6f2bf@linaro.org>
References: <cover.1798020584.git.qemu_oss@crudebyte.com>
 <14f8c226-557f-4999-bf10-647724d6f2bf@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, 25 December 2026 22:57:31 CET Richard Henderson wrote:
> On 12/23/26 21:09, Christian Schoenebeck wrote:
> > The following changes since commit 
> > 096b0687e608d8b29fb16768af27c46bb4a44da1:
> >    Merge tag 'pull-riscv-to-apply-20261222'
> >    ofhttps://github.com/alistair23/qemu into staging (2026-12-22 18:48:38
> >    +1100)> 
> > are available in the Git repository at:
> >    https://github.com/cschoenebeck/qemu.git tags/pull-9p-20261223
> > 
> > for you to fetch changes up to 3056b2f6089e97f799fe28fa34129b4b38eb50b7:
> >    tests/9p: add FID type atomicity test cases (2026-12-22 20:48:54 +0100)
> > 
> > ----------------------------------------------------------------
> > 9pfs changes:
> > 
> > - Fix TOCTUA on concurrent FID-type assignments (Gitlab issue #4664).
> > 
> > - Tests: suppress core dumps for tests expected to abort().
> 
> Test failure:
> 
> https://gitlab.com/qemu-project/qemu/-/jobs/19315115587#L730
> 
> 41/568 qtest+qtest-ppc64+slow - qemu:qtest-ppc64/qos-test
>            ERROR           42.41s   killed by signal 6 SIGABRT
> 
> Also fails on a local build, so it should be easy to reproduce.
> 
> 
> r~

Looks like incorrect endian handling by patch 7. That will take quite a while 
to address I fear.

/Christian





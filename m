Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D223606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=Cg5DAxMm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xivqT-0004zQ-DG; Wed, 30 Dec 2026 10:44:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xivqR-0004z7-C2; Wed, 30 Dec 2026 10:44:07 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xivqP-0004az-Mq; Wed, 30 Dec 2026 10:44:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=Yxkf2QFGxW+PEkj4CVsxEkQN6hhR610lUzrjctkdk3E=; b=Cg5DAxMmzbTKE+dN+dHfKz6FJg
 hghnAwq7TATN49bR4AiKSN+cXdjNQj48mp1otJihS3Rsigi4WEtLbrI0djFywBEbnRmfrP92CzzJW
 i86q/gRX5x5mEYdWGf8oB7EIf0Z8PlxY9NpyeCk4YUgtNc+QRia12uPbwuUjG1+AYKC/9enxhGePy
 0AMTIaqzPi3vsb3RY/P/NezpbE56P/uGac6MgoRUuu/tk5+cmoLNf5rSuCe7xSJYab3ArVgJJF2ub
 DC6CCOynLQpW355TAQWIZUREydL6bNfRmrr4RY8bhxCzAbpxpcWM5gffgBdcKfeuNzy5RijWEvPUt
 hzRHuixWyAsWaKOTbEXPMDfKnelsvcyiVw6qgyoVEDbUUZv/xA9ZsRinMS7AcrPSMlUPi22vcWUeA
 5CddSnvzlgRxj5IAUYLqSbs+QU24ma55dHAGxG6M9lnzudLK/bOg+aQgAWamtHhNfXzNj/jCAfK4z
 sXGZJpXK1Z0TNLiKYcicLephh1f3ivDWCZLuxp0nPhNAHFpsqhFqECkab9k4jmLxic7CPhfDKJkW0
 84HdOGT99YdKt35vt5H7E/s9scz0T23Y2OT/07zOmi70UxbkKTcV268lVIn/zWLP5Y37CIUnYJ4qG
 jr/LChELACEYTXMP9Wbe280oL1ApR/cqLDcF3dUq4=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, groug@kaod.org,
 Abdul Wahid Khan <wahidzk0091@gmail.com>
Subject: Re: [PATCH v3 1/8] hw/9pfs: make FID type assignment atomic across
 yields
Date: Wed, 30 Dec 2026 16:44:02 +0100
Message-ID: <6336538.lOV4Wx5bFT@weasel>
In-Reply-To: <20261230150601.3818463-1-wahidzk0091@gmail.com>
References: <1af9b2a21d327b9ccd2d7e562170015837e43aa0.1798454312.git.qemu_oss@crudebyte.com>
 <20261230150601.3818463-1-wahidzk0091@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, 30 December 2026 16:06:01 CET Abdul Wahid Khan wrote:
> Hi Christian,
> 
> The seekdir crash appears to be a consequence of the same unclaim bug rather
> than a separate issue.
> 
> On ed28ef47, On ed28ef47, unmodified apart from a debug print I tested two
> inputs that triggered the crash in 6 out of 100 and 10 out of 100 runs,
> respectively. After changing the rejected request to skip the unclaim,
> neither input crashed in 100 runs each.

Ah OK, so it was a direct consequence of this unmerged series, not a separate 
bug on its own yet to be resolved on master.

> Since ed28ef47 hasn't been merged yet, I don't think a confidential report
> is necessary in this case.

Yes, fine then. Thanks!

/Christian




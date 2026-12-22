Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D34606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=liLcgtxv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwni-0005fp-7r; Tue, 22 Dec 2026 05:08:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfwnf-0005f3-VZ; Tue, 22 Dec 2026 05:08:55 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xfwnd-0003YB-SC; Tue, 22 Dec 2026 05:08:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797934111; bh=jl/ERQMrd4MdkNpfMrMI/SxVIP+/SVKaAfT+sdu1cU0=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=liLcgtxvuYIldbICsbDXN++rOiKyYcn/pSkNJpt2NjMJIReAQ2+9SMEd7/vpe8oDC
 qe/bCxtfAzOMWuXCOk2hU2h5nTajBqdQv0gGVbomEB+27nJq8WKK/B8GhI2/2NmcG+
 KdYIS2N5PBDRdQR9L3tYf68ews0Ab1twN6D2mWZU=
Received: from blackfin.pond.sub.org (p4fd04b0d.dip0.t-ipconnect.de
 [79.208.75.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id DAE0D20490;
 Tue, 22 Dec 2026 11:08:30 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id ADD5A21E6756; Tue, 22 Dec 2026 11:08:49 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>,  <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>,  <imammedo@redhat.com>,  <anisinha@redhat.com>,
 <pbonzini@redhat.com>,  <jonathan.cameron@oss.qualcomm.com>,
 <michael.roth@amd.com>,  <eblake@redhat.com>,  <farosas@suse.de>,
 <lvivier@redhat.com>,  <qemu-arm@nongnu.org>,  <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: Re: [PATCH v3 31/31] qapi: Add MPAM cache introspection schema and
 stub
In-Reply-To: <20261216072917.1129052-32-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-32-ruanjinjie@huawei.com>
Date: Tue, 22 Dec 2026 11:08:49 +0100
Message-ID: <87qzf9vd8u.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jinjie Ruan <ruanjinjie@huawei.com> writes:

> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>
> Add the query-mpam-cache QMP command: the MpamBm bitmap type, the
> per-RIS MpamRegs register state and the MpamCacheInfo summary of a
> cache MSC.  The stub keeps non-system targets linking; the
> implementation walks the QOM tree for the board-created cache MSCs.
>
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

QAPI schema
Acked-by: Markus Armbruster <armbru@redhat.com>


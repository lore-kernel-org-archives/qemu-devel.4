Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8EC606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=gVt+IlhM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhQQL-00068f-2k; Sat, 26 Dec 2026 06:58:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xhQQD-00067Y-O7; Sat, 26 Dec 2026 06:58:50 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xhQQB-00048d-Uo; Sat, 26 Dec 2026 06:58:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798286323; bh=00ZwD7U8L8xfKHVGhla601ex12Kpls1bfdtJWoIkG4I=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=gVt+IlhMDQttOCdz2kxg1yTbId4RxjWYPlj3wYOaUicsDSpzAPXNe+DQhSvI0sbB4
 Y8BVaX0FX1hb6FbK4Y4VeHllDicuFzCntvVNh6LQ57zQ7hKDAhHnYEsxr+H5g9DpNI
 zK00/a7zVwUe5PWbj1vB8Wcet/syzRSjjAd6XWDQ=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Sat, 26 Dec 2026 12:58:43 +0100 (CET)
X-EA-Auth: /UQfXsZt6t9HXdONcnW72dQECjQ2HzVw45lWyPKpSYfMah04qFOi3JXjEZZEOKVQ3IGTeyJlIDky0wG7vVIJalwlTYDmXW5U
Message-ID: <0875ea50-7345-40be-be68-795138766433@mailo.com>
Date: Sat, 26 Dec 2026 12:58:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/pci/pcie_host: Make pcie_host_mmcfg_map/unmap() static
To: Shraavasti Bhat <shraavastib@gmail.com>, qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>, qemu-trivial@nongnu.org,
 John Snow <jsnow@redhat.com>
References: <20261225204945.54407-1-shraavastib@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Content-Language: en-US
In-Reply-To: <20261225204945.54407-1-shraavastib@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/12/26 21:49, Shraavasti Bhat wrote:
> Functions pcie_host_mmcfg_map() and pcie_host_mmcfg_unmap() are made static.
> Their only caller is pcie_host_mmcfg_update(), in the same file.
> The prototypes are removed from include/hw/pci/pcie_host.h.
> pcie_host_mmcfg_init() is kept public, given it is used by gpex,
> xilinx-pcie, aspeed_pcie.
> pcie_host_mmcfg_update() is kept public as it is used by q35, ppc440.
> No functional change.
> 
> Signed-off-by: Shraavasti Bhat <shraavastib@gmail.com>
> ---
> First patch, no functional change.
> Intent email: https://lore.kernel.org/qemu-devel/CAGq_MYmGFn1pRfsMC4p1h4_ek1NnOrBCvPxbE4bex-6YOYwftg@mail.gmail.com/
> 
> Testing: all targets build, clean.
> make check-qtest-x86_64 passes, including q35-test and bios-tables-test.
> 3 failures (macOS, exFAT) virtio-9p hardlink_file, test-filter-buffer,
> test-filter-redirector also fail on unpatched master.
> 
>   hw/pci/pcie_host.c         | 5 ++---
>   include/hw/pci/pcie_host.h | 2 --
>   2 files changed, 2 insertions(+), 5 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>




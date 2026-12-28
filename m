Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84953606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=P/PNvB+K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi8tD-0005V8-Ov; Mon, 28 Dec 2026 06:27:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xi8tC-0005Ue-0A
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:27:42 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xi8t9-0001UU-TM
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 06:27:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798457237; bh=eJeH+MJkJCNiJvAVFUJ4wfCM0/5SaqpJrgFSGTKNqbk=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=P/PNvB+KQoKz7uWFqaqqN8G5L/HSVYTz72TFCPYj8HzXCkeiGKk0NZF+tjkOcg/BV
 rEn0HbESzMgvC5hWltmo2X19bMyfyXq9H8zLvqMxzLagtxyErBr8n50MB7SIJOAJZK
 3+PNEG8pvdUc0Maj1BMFmubFx/8tGVvlgmIWmcXU=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 12:27:17 +0100 (CET)
X-EA-Auth: 0SAAEVXTvOCu/KINR0UDbBsiG0E3/f9zwxcszRd9b9ivnbbqZTlMV1FRsALK0BkCRUY2jx6i24ftVsZj9saLsCKkre93720K
Message-ID: <63e21384-5a9b-496b-95f5-5537973e2616@mailo.com>
Date: Mon, 28 Dec 2026 12:27:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH qemu v5 3/3] hw/cxl: Add Physical Port Control FMAPI
 Command (Opcode 5102h)
Content-Language: en-US
To: Jonathan Cameron <Jonathan.Cameron@huawei.com>,
 Michael Tsirkin <mst@redhat.com>, qemu-devel@nongnu.org,
 Arpit Kumar <arpit1.kumar@samsung.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linuxarm@huawei.com, linux-cxl@vger.kernel.org,
 Ravi Shankar <venkataravis@micron.com>,
 Marcel Apfelbaum <marcel.apfelbaum@gmail.com>,
 Michael Roth <michael.roth@amd.com>
References: <20260204173223.44122-1-Jonathan.Cameron@huawei.com>
 <20260204173223.44122-4-Jonathan.Cameron@huawei.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20260204173223.44122-4-Jonathan.Cameron@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

(committed as 6e1410fdcf7040b2c32a7845b423ab604384aded)

On 4/2/26 18:32, Jonathan Cameron via qemu development wrote:
> From: Arpit Kumar <arpit1.kumar@samsung.com>
> 
> Added assert-deassert PERST implementation for physical ports (both USP
> and DSP's).
> 
> Assert PERST involves bg operation for holding 100ms.
> Reset PPB implementation for physical ports.
> 
> Signed-off-by: Arpit Kumar <arpit1.kumar@samsung.com>
> Co-developed-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> 
> ---
> Changes mostly due to dropping refactor that preceeded this in original
> series.
> ---
>   include/hw/cxl/cxl_port.h                   |  20 +++
>   include/hw/pci-bridge/cxl_downstream_port.h |  12 ++
>   include/hw/pci-bridge/cxl_upstream_port.h   |   2 +
>   hw/cxl/cxl-mailbox-utils.c                  | 130 ++++++++++++++++++++
>   hw/pci-bridge/cxl_downstream.c              |   9 ++
>   hw/pci-bridge/cxl_upstream.c                |   1 +
>   6 files changed, 174 insertions(+)


> +void cxl_init_physical_port_control(CXLPhyPortPerst *perst)
> +{
> +    qemu_mutex_init(&perst->lock);

FYI this call re-inits the mutex upon resets, triggering subtle
locking bugs. You might want to split as INIT/RESET and call
where appropriate.

> +    perst->issued_assert_perst = false;
> +    /*
> +     * Assert PERST involves physical port to be in
> +     * hold reset phase for minimum 100ms. No other
> +     * physical port control requests are entertained
> +     * until Deassert PERST command.
> +     */
> +    perst->asrt_time = ASSERT_WAIT_TIME_MS;
> +}
> +


>   static void cxl_dsp_reset(DeviceState *qdev)
>   {
>       PCIDevice *d = PCI_DEVICE(qdev);
> @@ -92,6 +100,7 @@ static void cxl_dsp_reset(DeviceState *qdev)
>       pci_bridge_reset(qdev);
>   
>       latch_registers(dsp);
> +    cxl_init_physical_port_control(&dsp->perst);
>   }
>   
>   static void build_dvsecs(PCIDevice *d, CXLComponentState *cxl)
> diff --git a/hw/pci-bridge/cxl_upstream.c b/hw/pci-bridge/cxl_upstream.c
> index fb8d19539c9f..b6281cbd4cb0 100644
> --- a/hw/pci-bridge/cxl_upstream.c
> +++ b/hw/pci-bridge/cxl_upstream.c
> @@ -103,6 +103,7 @@ static void cxl_usp_reset(DeviceState *qdev)
>       pcie_cap_deverr_reset(d);
>       pcie_cap_fill_link_ep_usp(d, usp->width, usp->speed, usp->flitmode);
>       latch_registers(usp);
> +    cxl_init_physical_port_control(&usp->perst);
>   }
>   
>   static void build_dvsecs(CXLUpstreamPort *usp)





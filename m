Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAAF606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=gk9+bXlX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7l1-0005XM-06; Tue, 22 Dec 2026 16:50:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xg7kj-0005WC-1Q; Tue, 22 Dec 2026 16:50:38 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xg7kd-0002s6-Ea; Tue, 22 Dec 2026 16:50:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797976227; bh=fHkosekDMO6QnGPoDgwlcvRdF2yqLNgyiOuvXVqqxR4=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:From:To:Cc:
 References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=gk9+bXlXFU3JLvQzcigWlpg22dPCj0x96lsiZGceoxi+TBmYCMzUzKLEjQn8KzLf6
 wPla+r+yTBgKetW24QShVE0uLYgl+9bsdwSdypmxc0E2DMtYTZhRJXqdtrgT48ZKI1
 6WYgehhBPevrxnQTRQoBVfEmqjjotLcBLkCHieto=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:50:27 +0100 (CET)
X-EA-Auth: PnuL8cQQHVOUCBe5JufJGKLaJto5H8Wd8UN6M4BzIRt1ES2Gzpf8hcoikOUiL6fEUjvgjUagWOrF13SBtTuZGD/mOfSljnup
Message-ID: <f1c94e2a-f45d-4ffa-b9f9-7bd91d513628@mailo.com>
Date: Tue, 22 Dec 2026 22:50:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/20] hw/arm/virt: Remove virt-4.1 -> virt-7.2 machines
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-arm@nongnu.org
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Andrew Jones <ajones@ventanamicro.com>,
 Ani Sinha <anisinha@redhat.com>, Shannon Zhao <shannon.zhaosl@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
References: <20251017130821.58388-1-philmd@linaro.org>
 <aPJCIuoL2_C2wrv2@redhat.com>
 <85e8841f-a08d-4d00-9dcc-dc1d231c93ea@linaro.org>
In-Reply-To: <85e8841f-a08d-4d00-9dcc-dc1d231c93ea@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/10/25 15:39, Philippe Mathieu-Daudé wrote:
> On 17/10/25 15:18, Daniel P. Berrangé wrote:
>> On Fri, Oct 17, 2025 at 03:07:59PM +0200, Philippe Mathieu-Daudé wrote:
>>> Remove the deprecated virt-4.1 up to virt-7.2 machines,
>>> which are older than 6 years. Remove resulting dead code.
>>
>> Nope, that's too aggressive here too. Only the 4.1/4.2 machines
>> can be removed. The others are all still reported as being valid
>> machines with '-machine help' - they'll be automatically removed
>> from that list once their expiry release cycle is started.
> 
> Right :/
> 
>>>
>>> Philippe Mathieu-Daudé (20):
>>>    hw/arm/virt: Remove deprecated virt-4.1 machine
>>>    hw/arm/virt: Remove VirtMachineClass::no_ged field
>>>    hw/arm/virt: Remove deprecated virt-4.2 machine
>>>    hw/arm/virt: Remove VirtMachineClass::kvm_no_adjvtime field
> 
> So please only consider these 4 patches to review then.

Patches 5 to 10 apply cleanly and now expired, ping for review?

   hw/arm/virt: Remove deprecated virt-5.0 machine
   hw/arm/virt: Remove VirtMachineClass::acpi_expose_flash field
   hw/arm/virt: Remove deprecated virt-5.1 machine
   hw/arm/virt: Remove VirtMachineClass::no_kvm_steal_time field
   hw/arm/virt: Remove deprecated virt-5.2 machine
   hw/arm/virt: Remove VirtMachineClass::no_secure_gpio field





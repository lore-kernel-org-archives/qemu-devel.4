Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2354606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3+xJa/3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RULVW1KH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg6aN-00024w-Hl; Tue, 22 Dec 2026 15:35:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg6Zq-0001uj-Ep
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 15:35:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xg6Zo-0008C0-3z
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 15:35:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797971714;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KPwLfCKi3t1TSb39Gx3Fl+hw1M8LLY8bzQRW24EW7RY=;
 b=e3+xJa/3MFHpDAzFiRzA+N/8Qk6TmK4uiLUnArfi8AbPGI4crDEfRp0WToq2B3Rqoh4eXA
 PnkMQBVV/Bk2yFmyo48qkAUc58oZQP/cWbQZklRgWNJsryCswJ7N+eZu/Sms8mE4ZQAkgn
 jtTvlTP4gEdxVrrGlxGFdq4hTF7NkNI=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-31-XKcrkX5YPF2jYbUFU-qTTA-1; Tue, 22 Dec 2026 20:35:12 +0000
X-MC-Unique: XKcrkX5YPF2jYbUFU-qTTA-1
X-Mimecast-MFC-AGG-ID: XKcrkX5YPF2jYbUFU-qTTA_1797971712
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9247a0375b4so13970446d6.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 12:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797971712; x=1798576512; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KPwLfCKi3t1TSb39Gx3Fl+hw1M8LLY8bzQRW24EW7RY=;
 b=RULVW1KHt2tVpa4GQfD5+UQP+ThCL/LspZdhgN7NhHSM1fDhe76gIkDtCweQCypUJo
 A18BfAjGTlwuESPGIFLXh/Q2pTBqbPoMkxGliIpskhadimcIJuiWI9QReVYEU6hMSvBZ
 0EtjB7QcObaLFN/3VpIGrKOzfbDWukuLRqinECgFhDHTISCCksximpvsXBCstixN0FAP
 foyX6ZdOkiGIZ4einAYsEVm/YcvI4KsMjUUKjvKpav69zMtns7EnxY8PNVVBgk4fJLyB
 Xca5Etwv2P11DmXa5H2u039kD2wJTemtt/iobb/6IDnyBI0QrvtiWbnTt6dkLxthxAh9
 ekFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797971712; x=1798576512;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KPwLfCKi3t1TSb39Gx3Fl+hw1M8LLY8bzQRW24EW7RY=;
 b=saDGjBiLigD93aowuPsjydQ2SG4QlnyFLdncP99dPfCYLH2W9gqhg9fur2GsAyFUHs
 URjwo8CdU8ORxtA+6GctB2eY0fDyQ6bkhWmuOVhzBiE9HTVYxNbFgRzEftWR4ym3+4xT
 DbAGjLV1cBpZ/VtBD7ks+lY5RthMTiuA/CFG9ilcPJrelCGpKTJMBQ57D7wnBZ3HnYrw
 D8gD0nwmC8cyT+RIhHNSY0ny11+1Vezlso1NoQQ9oM9+KX/HRo/cxUJuIpXleqHI6TSb
 pg/mx+VeIQpwzNYxWQ0xp4kZqKRh1nSZ3is2HtapKgH17daTGavF3WNqPq0syynJdyYa
 X2ZA==
X-Gm-Message-State: AB4q+uH2z4JYahGjEpspDz9LGBf76K3g0ZObSY+H76C6yiDpQPdDUroi
 xHAKjS2vTnNfLzbNF/Cw2mLD6ONaq9h7M0dO4Ey3fxVtrylLHI6dlnYdheLlpsiDssIIyfW7y7x
 kFFLJiXYScN2znYNTQcn8uEosvIyswcbuffGsIcpXr4a/ZtRb2as5KRfa
X-Gm-Gg: AZFdTZfOdCbw7u/oQfX3lG+aVONzvHmfh2tODF0H+FI6L+zY9aB1Dov+t5xqzVWj8NC
 P1niWAXicfGYRSr4JhUtplOco/7KQl67wu9N+xJF88TicH6MADGFlSNzbae7p9p5E52Ns3LCsXj
 ohgAr5Y9jOOpq+HP4GxVIAWqOAtBaIxO9OS6NjrA5zJyXvBiPiQp7b+VAhUlTR81XBXXpWmuHWb
 ZYjiFxDhMkEe4nb6gp3r/NTM8vYgleBilPAxxuWj572U0BGSC/eB8lmz9FhTyTs37SboaUA2j2A
 eL9SPkOnyvEBkfFLpVFobZUNiRRNDyy/Y5GrBXzsgx1XNswdlJnGB4XvFJq/b/Gm1RlhzAXcAYw
 OAHtj+EmVfhu8BV8Hy8o8l41GqdZW0nmEEpYtkngA8tqIPiYt2bcil8o=
X-Received: by 2002:a05:6214:3201:b0:924:9217:3796 with SMTP id
 6a1803df08f44-9249fe7ed2fmr64157106d6.42.1797971711596; 
 Tue, 22 Dec 2026 12:35:11 -0800 (PST)
X-Received: by 2002:a05:6214:3201:b0:924:9217:3796 with SMTP id
 6a1803df08f44-9249fe7ed2fmr64156516d6.42.1797971711009; 
 Tue, 22 Dec 2026 12:35:11 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef37f30sm87627276d6.33.2026.12.22.12.35.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:35:10 -0800 (PST)
Date: Tue, 22 Dec 2026 15:35:09 -0500
From: Peter Xu <peterx@redhat.com>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mark Cave-Ayland <mark.caveayland@nutanix.com>
Subject: Re: [PATCH v2] system/memory: Convert MemoryRegion properties to
 class properties
Message-ID: <ayre_dGaPOKEBQys@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261208-memory-class-props-v2-1-f12d558dc98d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-memory-class-props-v2-1-f12d558dc98d@gmail.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:44:43AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Instance-level property registration via object_property_add*() is
> deprecated in favor of class-level registration in class_init (see
> include/qom/object.h).
> 
> MemoryRegion objects are instantiated heavily across all target machines
> (for example, 75 regions even on a minimal arm 'virt' board). Move the
> "container", "addr", "priority", and "size" properties from
> memory_region_initfn() to a new memory_region_class_init() callback so
> they are registered once per class rather than per instance, avoiding
> redundant per-instance ObjectProperty allocations and hash table
> insertions while allowing class-level QOM introspection.
> 
> Verified with the unit test suite (111/111 including check-qom-proplist),
> qtest-arm (44/44), recursive QMP qom-list across all 75 MemoryRegion
> instances on arm 'virt', and live QMP qom-get queries on both root and
> mapped MMIO regions.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

queued, thanks.

-- 
Peter Xu


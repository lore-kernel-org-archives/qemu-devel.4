Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3480B606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 07:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcADoalB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhLv6-0006qQ-JS; Sat, 26 Dec 2026 02:10:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kingjinqi729@gmail.com>)
 id 1xhLv4-0006pb-5i
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 02:10:22 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kingjinqi729@gmail.com>)
 id 1xhLv1-0002Fp-7k
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 02:10:21 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-387486ad5abso7149349eec.0
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 23:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798269017; x=1798873817; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HL87w5fRfy9AHGqQB4vyRoD/DI4LS/EtPiXmE/pLVdI=;
 b=VcADoalBTDkIL3zgvZks9tr33J211ESgBgE0rTDQFLDtKIlu3v4O1f8GuaPljBcWF/
 7/sSwlP9j0NgknFn6AzNRB42PBCBApN64YtBppzHRTPcULKPP8JCa0q1iwmPNnecf15W
 W2Iq5U4GJvgYFnk/1zQhryhiNhug0//dVfFRl3bYIUGm1O47W1QVyTWIgZOHRA+r32+C
 J7AgcbrGKhrqnH94Hj72QRoj9Zi2AUHX/mkXtQZiuQZGgTJEgBl95FmJJ3jHKCENYpsV
 SfmHuRFziOaOlDdeZDOd7X9PqjLBPno8TqQmecqY3C5CrpKjQhnNw5x/EUai504Mdj98
 YKTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798269017; x=1798873817;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HL87w5fRfy9AHGqQB4vyRoD/DI4LS/EtPiXmE/pLVdI=;
 b=srY7RNn6A8aU1i3eDNCLfilt473J+7Nzarn4ktH/aaHH19ksEKLobkZQHZ2DFSqPe7
 LL5uddCUP0dBwH5R6FvMjy+ekJVGJviNN8tsGICKp4tq8h3pxpkCO4VNJNGhi7RYnxRM
 /E9bN1cdiFNkKil4vYYUviJ6J4vk1VbNFgSoirl9tQhghU0LOZM5C7GgcxWD3bkNv9u4
 WfOzlMIqgQTY7RrfoIfXvySWj+oAQScLZXRuWm6KriiM2mr/YVJinDP6qzTJMomeb3MB
 a9AAB4K/zNH0slM6aXgHQTcTuWS+Kw/Q+VCGBpXUChJ2FrnoIwqG37wMWAqpxMpXcRBz
 bbzw==
X-Gm-Message-State: AB4q+uGaEqWNw7F4/4dAggj6Y++O46k3xvmax0XKDX7CLQe453gkiu3X
 W63grz35mg07/zVRUPqHmqr7nLTyrYbeuDsxjxkLVkfZLAuabB6wV3a/Hp0rBEQjm/Ti
X-Gm-Gg: AZFdTZeO5rMbw9xrZrJJYXMpqP8lbQvCu6ndp9OtcMBYlJ3F74RiYGtZqJudvtwA+li
 Hlf6cKYW4jVt7wFAIZ8U+RCyqbuWlybq8/XTAda/OBkp8De0sWvWt9sctAuatWlIW6Fvts1Nqr2
 2zJySuF5Ez8pIaYYJlB1N29wfodv+R1fNQO88ss1UDyLk5kqnhqk8P0Rj2Deap3ESvBdsazoM6L
 yJ7suR3MYp0HmbtAENDkaUPOLEldVII36M32Uqbdeo5ptJskX++fQQGjwlnMMlwjlySUUAPrWWG
 Uy/JqXAbWFRc24YDbKiHUF/634Dj1bzi0thvqnlrQM/cRxYgM9paZl8VMcv/3qWxHgn9jrFrZi7
 /06AV1rDllBwbiqjt3PuwkhrcE40q5IFFFcWwewisYoezSpNue/5oK3D84AHlc4VsyS6ffC3nV2
 AfSrxOMNdJlxFyJOJ/ga4Yj7ABkz7VGPyEzswEvfhqy9UdAn6v6OJFoNEdlcpv/uwDEt7RxEZwv
 vuk4QTFb3cGJQn8bNhqkeQKcEng/2RKaYzkqVfQ3d6R+VTAJiQbprKnRVXDkP6lLbs0gJi6xpYT
 s/dylL7BoabNPuDko++avxbiDWAi+aIsE6XVwDnbB92YfOcN+WgXncL6oB7nTamB7Q==
X-Received: by 2002:a05:7300:6c84:b0:38d:5c0:9b0c with SMTP id
 5a478bee46e88-38d05c09ba3mr17378482eec.16.1798269017150; 
 Fri, 25 Dec 2026 23:10:17 -0800 (PST)
Received: from LAPTOP-Q25P4FKT.lan ([2001:19f0:6000:20d8:5400:7ff:fe06:eee5])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm14970562eec.13.2026.12.25.23.10.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 23:10:16 -0800 (PST)
From: Jin Qi <kingjinqi729@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-stable@nongnu.org
Subject: Re: [PATCH v2] hw/intc/arm_gicv3: Fix out-of-bounds access on LPI EOI
Date: Sat, 26 Dec 2026 15:10:11 +0800
Message-ID: <179826901138.30256.15253516297234091820@gmail.com>
In-Reply-To: <179760741870.31544.2172648753041412259@gmail.com>
References: <179760741870.31544.2172648753041412259@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=kingjinqi729@gmail.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ping

Patch status on patchew:
https://patchew.org/QEMU/179760741870.31544.2172648753041412259@gmail.com/

Thanks,
Jin Qi


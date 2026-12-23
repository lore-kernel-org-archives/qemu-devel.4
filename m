Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92875606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdyndAGr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgQFk-00028t-Aq; Wed, 23 Dec 2026 12:35:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xgQFH-00026c-6t
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:35:27 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xgQFE-0001MF-29
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:35:21 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c59da68672dso323309366b.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798047317; cv=none;
 d=google.com; s=arc-20260327;
 b=Vw3jN2GsX0zJmC7M2ZmY+M5H3KrjqMt34VGoP1ujSqoEoo8+ro9GcEOvNQbtaBb437
 A7e6AYg6CCFuE+K0BrLalgJbEBi5mAs/sFWDLDkiFhi7kjCGcbBIc/reuxXdJITnrJIJ
 vBfsfdzSjl9t/pcgl+G6VbE2J5bIZU+nelsE5RfPAYvvcfBhtSZFk+8aHFaqIVV+6u1W
 pX/fH/DFD2aN6oN3K+SbGU/SQCC+Nnsi3pOghLBRmbfV21dJkf/iha/PQSiUZTe7/9i/
 CVMVII8DRDmD6iKKQzHN+E2yy1kTuck/HUYZc90TYE3o2tPHrHm0uXE9tuTtB3yAgY0d
 pKDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=M3P/3uYwH3A7OjZySA8KM/AHhWvmF4E9rlnxrolWnxY=;
 fh=7Szy0Du7zjaUY/wY0xo8ID5JvzcM5WaOz+8Hpsx9nHQ=;
 b=aqovI0wpLvt95f9Ygvesje8+nE+LES+a+84LTW2DGVZbKMovDj7TIjT/kE5+liqTZC
 rpSsXfUIqurU2/ANa80svBJvGDdJng4MZl8s5x8A+SjE3Dl7CLB1Hqg6Je6q77HpXsEc
 Y77JTp2Lg4Ee3/BItahkt/FouPobp+IoxVEZkNlF9rr+yvU9EvvdVEF/5QNc9+g1AfYI
 ndm0DYYmWZUcsufA+f2xVJImKAeCLgtDOnHLMAq0/LehCzsZaJDY6JT1i9j4VOhpnPX1
 ao6OFpnCW/ycgHT8Wdk5DeZMlGhOTwuCFAch7T6RjxWFjZg45e99P54aaU20vFmY/ELe
 VtCw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798047317; x=1798652117; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M3P/3uYwH3A7OjZySA8KM/AHhWvmF4E9rlnxrolWnxY=;
 b=DdyndAGrTrXjElCVQoY9upZWqJA/NI5XJzuiU0R+Bdi+wd1gv42eveiv75D1oOsD5r
 z9K0ukkoOggCVrzwfkAZBcJ60UY1q9cyi5MDeuNZW7R/XTbVPCdOD/XCfv+w+uYP2NTv
 NiqG2vt0r1SoP1H5IG9B4e91VYkChv3RHX9/q5/aMi1KIVPJnc8nft8trm4sE+3c2mG7
 azLXU4AcYb0escU4PINlKo8BjuA09NmB/SiWJVrK/GGlPPFRSnYILeJr+UmbEkdj0BDM
 lNISzD8nA87Qli8HeA9r9w4aAH/3t+wRJ5Q20YpzciAbg5itmMJRtL+DIZoZfFawEIf6
 kBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798047317; x=1798652117;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=M3P/3uYwH3A7OjZySA8KM/AHhWvmF4E9rlnxrolWnxY=;
 b=opGeuvM3mFlIp/Sepl6OSF3SuUL/A0FZAd6Kf6Bn8whEcllwxTuNU5LJFPWZ535s3N
 uBoErUdqPfxq2jvvCzt7LTxlyuGHaIqJkwvuJSPvRDzox3XHm1OHdQhpwAzZ1wymCF8g
 W156DDP8NOGpcpDtXkOHo/bsKKJCXtWDAloVb31rf4GGfSgNA7+5qtSopkNwiGSxV9m8
 Z8XUuSPZf5XmWfCYzT0rz5ns+3sF3TqRncitl3K4JNDrgpUyEy4cx5l45z9QOVGXxiuH
 KVhrKLNBKG57PWOeDKs5f7X5+gB1CGz+k3VVmAeEeg3HE7E0elZrfzrY0prxeKARNkyW
 5oXQ==
X-Gm-Message-State: AB4q+uHVyA6aUUxHi/HCxgKa6DiMgxnWAcELvRX0e7k1IX/X02UNQMEx
 F/PVPGPlbgsBVINEDZpQHl2bsTfhnp/+2SAEP2TRyZONOIicPEIy+PgSvx/ix4FyGQ0wsBF1ZpJ
 BtSF9QA6araUcaxn95uRSbQChgVWFMfQ=
X-Gm-Gg: AZFdTZdprsZnFHuTrE+IwJchk0LZrx5sQ0lTfbtclW2KM0swmYBOkCX4gJxZrQM7iHP
 YsSw9fe4WCEmrOMST236F8kn4NBLIxpPWckfEEm3p/afS4eQqj7Izzm2o+NjEgBJsRJKx1dnhbX
 bhcFdTNLgXpCj+GeuPhYZAp0ok015J1FyEnZ0Xvnn4EpahAF49opoDngUf6qJR9Yhq+mNgOAnig
 4EPdSxxavcTa1zb29J+7F+b7AiG7vxFLf7snwxpoVoO8e2WmjN9gXz8ilziJoiykPlo+6OaH2vs
 07ilNsB56OlZegUuXDV+p5Lb0ngcTHJxcHCWPt7eywhzebvTH8ZkSg3sKXNdSYGS+JceXVC32A7
 q9Ht1CWzTGcflSa60CGoF1Jn+vxBWACblt+WmCAL7TQL9tty3wze6e8zICb+7U4wEzrQ90QmvpS
 QNMe87eUFX9Ut+9bsafzWiGRrZ0g/l2nIA5yeHOQ==
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id
 a640c23a62f3a-c59ea934c87mr404664366b.45.1798047316769; Wed, 23 Dec 2026
 09:35:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
In-Reply-To: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Wed, 23 Dec 2026 18:35:06 +0100
X-Gm-Features: Aa3M54qSZ4Mq9qVxy5A0E0_aw1z9QFTavoYwhe3ktWmdEhYChUjJHrhJ0Uy-cZQ
Message-ID: <CA+xk8n_cmiH5Ye-tidm+V7mjfD-KKwvZapvgFS4mnOyhfm6K7w@mail.gmail.com>
Subject: Re: [PATCH v2] hw/i386/kvm/xen_evtchn: use lock guards
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,
Just following up on this patch to see if anyone has had a chance to
review it or if any changes are needed.
Thanks,


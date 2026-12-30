Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFDC606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cGzAt+Qt;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=E/FsfUmj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj0Nk-0007x4-PZ; Wed, 30 Dec 2026 15:34:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xj0Nh-0007wa-DU
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:34:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xj0Nf-00020G-Sj
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:34:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798662881;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=tNaPZh6ldnn45hfsEv2aV3EQ/n+Vt3WT0dJsIzgwrTQ=;
 b=cGzAt+QtmdgqEV6G7c4phPbuRUwulVTqGBToVlhpEWXaAoTvR+5GVvkMJ7kswhya3FJtLy
 TlWYAsElLbLV/OhwqOcTBAHk/Y3OCwTuNpSyTjPvJ9O0SaC+IRObOaWSNNttK8A6eYjg42
 4HF87istS/o/V7Cqj8dSjBP4CG1x2O8=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-191-J2SBof3hP1C8AOBbD9et6w-1; Wed, 30 Dec 2026 20:34:39 +0000
X-MC-Unique: J2SBof3hP1C8AOBbD9et6w-1
X-Mimecast-MFC-AGG-ID: J2SBof3hP1C8AOBbD9et6w_1798662879
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so770579685a.1
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 12:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798662879; x=1799267679; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tNaPZh6ldnn45hfsEv2aV3EQ/n+Vt3WT0dJsIzgwrTQ=;
 b=E/FsfUmjg0ZWbm72RrW0X878MCGf8nEkhS5WOmHidhANaaX6vqzgIGaGzmz3fEevY2
 SkRbw03fA4cFtfezz/dZTfBtxzrnIRe2fkxaWjjaetmsHsC6jnTW/d7soBWhhwc4Q7/2
 NNl6C2p7V5dNauqxVuxba0U+dWwIVZ7HpZv89zKsHJesK6Swli0FuHjSmLYhtYHWXVGC
 eQarD9W+7p4UsRkqTeG/BZrbR7KAiUJu2dfjWVXTSUbGUZ32OE35OYsJS+dBdsz0R3U3
 8ZMixeFOjvNKNIcD+/xNRNAvOr/Z1+nkycc8RduX1315WKo/Ou9TiK/EF7EsP3Z001VS
 G6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798662879; x=1799267679;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tNaPZh6ldnn45hfsEv2aV3EQ/n+Vt3WT0dJsIzgwrTQ=;
 b=mhikDDJjax8JrYArJuZ8o4zpKs7XOfUQK71cfzu8wD2sPo86jeyWD5Y8kWKztdHV1E
 6T/H0zk/XhcvNubtKLSMQ0CsJFjkUFv3tkqhIdnLJUcVLvbmnDE163UBM4LWaoXoyZXY
 ufTsmaDAfgt0WQyjV5KB50VO1L7oXqasfg4pF+xBP/nnn0q2QPjc4nD/tagIFE0190T0
 mOMvzsjokpcTi9VO8es9Fu9x+ONRHqa9vdlgagcxgZ03JYJfQ+kTU6a0SCXb6o+sPWI0
 miz2lG3jeVMT38RLAw0jIJDI1M/8UZv+9DFqs4pdfEnAhBQvj/xM3Wu6CjMqxWYaXfZ8
 iFEA==
X-Gm-Message-State: AB4q+uHx5+VleS3xJJ+WLDYSva7zGYaTfEkc/xm7Mq+APrCPvn0IJzma
 G8I86uULjZpvS4gniyCy0riCY8n3C0CAjTAQ8SfJXZhosvBRCdbCMV6FvfOHg/kDyAuPIhu/Zlo
 pTJea642XcEqUdVRYYKOwrJ2cpy5DzPTAj2tfhxTdysAMGbnDs7gW5Q5M
X-Gm-Gg: AZFdTZc1lMJ4e8xh1Ht62S8aelDM7ChL9sb43Wwdt2JX9B1hu0+Tl+VdJJ+KXDwzHJN
 7xpnYNiMW0Qy6e6ahLs5ecHkllznzryFN9IVwvtvHZXXP9IypAQLoode1qeph5lSgyQzG/2YZ+u
 qf59M3ZWV5+RJ3c4xfdZbP9O2Rx1t9X3BfwFHRhg0wXE6bC/wpiwL48I+xYYEZtmfqaphaUL6aa
 GgEo7+JIk71ZdOsC5i4zLHkPXCeWXN6XjW5ZKQGwDygyNw7DySY8QvboVWkEvDcQ9qtcjoYqWDt
 KA7ePvIDNlophfrtUNZvR+BpiwH6+NrBCjOzPPA0SEt1kWrETwOb7gOjJsG/40dL1nE2ck+cT9z
 c+05uzDwldZKitEawdTHzAV3w683MWsiJBMHwqKizNy1IQ2ZFmJ8Rd4s=
X-Received: by 2002:a05:620a:460a:b0:949:721a:184e with SMTP id
 af79cd13be357-9562ba39291mr5219556885a.36.1798662878903; 
 Wed, 30 Dec 2026 12:34:38 -0800 (PST)
X-Received: by 2002:a05:620a:460a:b0:949:721a:184e with SMTP id
 af79cd13be357-9562ba39291mr5219553185a.36.1798662878326; 
 Wed, 30 Dec 2026 12:34:38 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951df9f7de6sm2660075785a.26.2026.12.30.12.34.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:34:37 -0800 (PST)
Date: Wed, 30 Dec 2026 15:34:36 -0500
From: Peter Xu <peterx@redhat.com>
To: Ali Wehab <aliwehab@gmail.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "mst@redhat.com" <mst@redhat.com>,
 "lukasstraub2@web.de" <lukasstraub2@web.de>,
 "farosas@suse.de" <farosas@suse.de>,
 "qemu-stable@nongnu.org" <qemu-stable@nongnu.org>
Subject: Re: [PATCH] hw/isa/lpc_ich9: make the RCRB remap in post_load
 idempotent
Message-ID: <azVq3FO4G9l-dpoa@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <DU2P193MB22115DA0501870F994626B21FF21A@DU2P193MB2211.EURP193.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DU2P193MB22115DA0501870F994626B21FF21A@DU2P193MB2211.EURP193.PROD.OUTLOOK.COM>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Tue, Dec 29, 2026 at 08:06:19PM +0000, Ali Wehab wrote:
> ich9_lpc_post_load() calls ich9_lpc_rcba_update(lpc, 0), i.e. it
> assumes the root complex register block (rcrb_mem) is not mapped
> when device state is loaded. That holds for a normal incoming
> migration, but not for COLO: at every checkpoint the secondary loads
> the device state again (qemu_load_device_state() from
> colo_incoming_process_checkpoint()) into a machine that has been
> running, so rcrb_mem is still mapped and adding it again trips
> memory_region_add_subregion_common: Assertion `!subregion->container'
> and the secondary aborts at the first checkpoint on every q35 guest.
> The i440fx machine has no RCRB and is not affected.
> Decide whether to unmap from the state of the region itself instead of
> from a caller-supplied old RCBA value. This also lets the config write
> and reset paths drop their rcba_old bookkeeping; their behaviour does
> not change, since the region is mapped exactly when the old RCBA had
> the enable bit set.
> Reproducer: start a q35 guest and a q35 secondary with
> "-incoming defer", enable x-colo on both, migrate-incoming on the
> secondary, migrate on the primary; the secondary aborts as soon as the
> first checkpoint is loaded.
> Signed-off-by: Ali Abdul Wahhab <aliwehab@gmail.com>

Hi Ali,

The patch format isn't right, please refer to this in case helpful:

https://www.qemu.org/docs/master/devel/submitting-a-patch.html

Thanks,

-- 
Peter Xu


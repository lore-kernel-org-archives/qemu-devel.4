Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BFE606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 21:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pIxNhWFY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhw1O-0006Lo-Fc; Sun, 27 Dec 2026 16:43:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhw1M-0006LN-KS
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 16:43:16 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhw1K-0003RY-Jd
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 16:43:16 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f15bc78cabso1114189f8f.2
 for <qemu-devel@nongnu.org>; Sun, 27 Dec 2026 13:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798407792; x=1799012592; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0OBIctFwSUjTsdme2SWChzTAVbBfO+e4jgcZNYuvw9g=;
 b=pIxNhWFY8FbC3HzJ9EEyUGAKr1eB39H7MrgDuDu/dlAor8UZO0JYHBkSphziBlHCV7
 kJPt9hEmr6mCQKDWE2ZQ2wSQY2PIre8W9GRjKqPMAhpeoO6KXs1i54ggrku0PGOlT0jn
 3GfinXmRmjJLY4SC7U5zYJzogMHzzNTUU+QuXK2dwY5xLiUOUuN0lElGR4krBX2k6AL9
 /nPcgB9gM6Nq+yWFcAYcI6SC5dAkTR1dxDaMPQPv6Bh5/F8zVdnvU7tY2thONXmpZrjZ
 kuhtka2BFmID19sVD3DNPzs8w77Utx1GeGbxiz61zH5gcSlIYWux3vEpf/Ll0bvmNon8
 0BwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798407792; x=1799012592;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0OBIctFwSUjTsdme2SWChzTAVbBfO+e4jgcZNYuvw9g=;
 b=FypNP7K5zMmYUIx2lt2wSUu3fJT3lI8Hb4jBHMRunTiArEFbn/dkQaTCOJwSg/cRWH
 gJhhyjEQjGjnhkU+QdKZrVhHhXLMjE2KqSJyc3pUM/N8GuAzYkHzJdobK2ZFgWbk4OnV
 5BUB6g/5CvFi+OFcz6T9QfLoEvC8rtJdje1YcqU2+xAlS3SUzEtX4Jzpf9BDkAXScu7T
 Y6U6DKAnsZkPnbCmCX3hkQ4nWME4ljpTzxn8bgt9LvH5aHfAPACBS3Ig8LhZMU6CgEql
 CIiLtsUgasiqPr5frMAz7apZHdSLVIRFpOBLZ+5fTKMdEvGFELvEyyO+6lR6GtN8sTWQ
 nezQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGb7UwahKpaSRU7A0pbdbVUwyN3L1iIGbA3xylzq5RWThhkQv32sYePsKMSlkJie1GNWnkiSaYkw4QP@nongnu.org
X-Gm-Message-State: AB4q+uFTZHo7ahYHSAbIAb0ApjllkYhBcilcdeWrSaKsw+JEKG6UUQRG
 Pw9VvdRLg719EssjFUrKuSWRB1tRWgVAKsOiRpIC3FW5CnebL5x0Jw5DCe61nQLTCY0=
X-Gm-Gg: AZFdTZf3t5QsPWsUisD6tvgoyxrtc33drJ6vVXQKbZCOCiAQq5j5ueNfcZ0AV3De1BF
 DtTyKekbU9jpwZTtncIgy0Hk+5F5/ZmXzkYBiTSNjE505pI/XbD7VmDZFfcZu9764rm3eIpXAiO
 q46cQexaLKfpht6kaYGWvm4THSEF1giOwYDAUnJVO7cV1S15hoZmPjHpgj8iTTGvIf+lKBTuXx7
 lNxY5WolhfDeD56goYDtjlD4qjRja31SnYXFmoqLFQDcPyjySiMjw76tSzvgwTo7Tpl9eJQOFmZ
 TT06aTKErF1HtirAsMW+G+If3L7ZRSWf9PlbxOFDZxyMxFkcoUAcLMG4HZlYRm4pN1TzQG7SwxI
 w5A5LU0I1iaOH3J4/ywsHcwUnSUaveoWX5dyLRTHsq+4CORhuLvNXWmwmTDxTJKb+XgtVzgJfBn
 pRO7Fcai9xuqKLhofeG6bAfIo8bb9iDJI/8A1KlHC5zG6d7YAMBtJVa35kfeEBXQIAYg2ul0/5w
 pHh/nGXc+VaETTaGONrsdlb3O6H0g8ZGj8fL166BE6xzFQPE2nTB1+pri9qkuFbFT6fdjoHIQbt
 OSYsRBkJqxH3xk7W3PfDlAx3n8uZn1YW3AkDGeWmd7aPhJVyusXHLIi6PiQbPHYQrPyIeW8=
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id
 5b1f17b1804b1-4bdcf891506mr282153655e9.6.1798407791765; 
 Sun, 27 Dec 2026 13:43:11 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm470948795e9.10.2026.12.27.13.43.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 13:43:10 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 836E55F86B;
 Sun, 27 Dec 2026 21:43:09 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: David Woodhouse <dwmw2@infradead.org>,  Paul Durrant <paul@xen.org>,
 Paolo Bonzini <pbonzini@redhat.com>,  Richard Henderson
 <richard.henderson@linaro.org>,  "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org,  qemu-trivial@nongnu.org
Subject: Re: [PATCH v2] hw/i386/kvm/xen_evtchn: use lock guards
In-Reply-To: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
 (Drif Abdelmalek Mohamed Said's message of "Thu, 3 Dec 2026 10:38:51
 +0100")
References: <20261203093851.11510-1-drifabdelmalekmohamedsaid@gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Sun, 27 Dec 2026 21:43:09 +0000
Message-ID: <87o6a6jt76.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com> writes:

> Replace qemu_mutex_lock()/qemu_mutex_unlock() pairs with
> QEMU_LOCK_GUARD()/WITH_QEMU_LOCK_GUARD() in functions with error paths
> and early returns: xen_evtchn_bind_pirq_op(), xen_physdev_unmap_pirq(),
> xen_be_evtchn_bind_interdomain() and xen_be_evtchn_unbind().
>
> No functional change intended.
>
> Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gm=
ail.com>
> ---
> v2:
>   - Rebased on top of current master (some changes from time of sending 1=
st patch)
> v1: https://lore.kernel.org/all/20261128103100.357-1-drifabdelmalekmohame=
dsaid@gmail.com/#t
>  hw/i386/kvm/xen_evtchn.c | 62 +++++++++++++++-------------------------
>  1 file changed, 23 insertions(+), 39 deletions(-)
>
> diff --git a/hw/i386/kvm/xen_evtchn.c b/hw/i386/kvm/xen_evtchn.c
> index 5a986c1e2a..5d09d52ba3 100644
> --- a/hw/i386/kvm/xen_evtchn.c
> +++ b/hw/i386/kvm/xen_evtchn.c
> @@ -1916,29 +1916,26 @@ int xen_physdev_unmap_pirq(struct physdev_unmap_p=
irq *unmap)
>      }
>=20=20
>      BQL_LOCK_GUARD();
> -    qemu_mutex_lock(&s->port_lock);
> +    WITH_QEMU_LOCK_GUARD(&s->port_lock) {
> +        if (!pirq_inuse(s, pirq)) {
> +            return -ENOENT;
> +        }
>=20=20
> -    if (!pirq_inuse(s, pirq)) {
> -        qemu_mutex_unlock(&s->port_lock);
> -        return -ENOENT;
> -    }
> +        gsi =3D s->pirq[pirq].gsi;
>=20=20
> -    gsi =3D s->pirq[pirq].gsi;
> +        /* We can only unmap GSI PIRQs and emulated MSIs */
> +        if (gsi < 0 && gsi !=3D IRQ_MSI_EMU) {
> +            return -EINVAL;
> +        }
>=20=20
> -    /* We can only unmap GSI PIRQs and emulated MSIs */
> -    if (gsi < 0 && gsi !=3D IRQ_MSI_EMU) {
> -        qemu_mutex_unlock(&s->port_lock);
> -        return -EINVAL;
> -    }
> +        if (gsi >=3D 0) {
> +            s->gsi_pirq[gsi] =3D 0;
> +        }
> +        s->pirq[pirq].gsi =3D IRQ_UNBOUND; /* Doesn't actually matter be=
cause: */
> +        pirq_inuse_word(s, pirq) &=3D ~pirq_inuse_bit(pirq);
>=20=20
> -    if (gsi >=3D 0) {
> -        s->gsi_pirq[gsi] =3D 0;
> +        trace_kvm_xen_unmap_pirq(pirq, gsi);
>      }
> -    s->pirq[pirq].gsi =3D IRQ_UNBOUND; /* Doesn't actually matter becaus=
e: */
> -    pirq_inuse_word(s, pirq) &=3D ~pirq_inuse_bit(pirq);
> -
> -    trace_kvm_xen_unmap_pirq(pirq, gsi);
> -    qemu_mutex_unlock(&s->port_lock);
>=20=20
>      if (gsi =3D=3D IRQ_MSI_EMU) {
>          kvm_update_msi_routes_all(NULL, true, 0, 0);
> @@ -2095,7 +2092,7 @@ int xen_be_evtchn_bind_interdomain(struct
>      xenevtchn_handle *xc, uint32_t domid,

I would split the change up into a patch for each function. There is a
lot of code motion to follow in one big patch.


>          return -EINVAL;
>      }
>=20=20
> -    qemu_mutex_lock(&s->port_lock);
> +    QEMU_LOCK_GUARD(&s->port_lock);
>=20=20
>      /* The guest has to have an unbound port waiting for us to bind */
>      gp =3D &s->port_table[guest_port];
> @@ -2112,15 +2109,14 @@ int xen_be_evtchn_bind_interdomain(struct xenevtc=
hn_handle *xc, uint32_t domid,
>              if (kvm_xen_has_cap(EVTCHN_SEND)) {
>                  assign_kernel_eventfd(gp->type, guest_port, xc->fd);
>              }
> -            break;
> +            return ret;
>          }
>          /* fall through */
>=20=20
>      case EVTCHNSTAT_unbound:
>          be_port =3D find_be_port(s, xc);
>          if (!be_port) {
> -            ret =3D -ENOSPC;
> -            goto out;
> +            return -ENOSPC;
>          }
>=20=20
>          gp->type =3D EVTCHNSTAT_interdomain;
> @@ -2130,24 +2126,16 @@ int xen_be_evtchn_bind_interdomain(struct xenevtc=
hn_handle *xc, uint32_t domid,
>          if (kvm_xen_has_cap(EVTCHN_SEND)) {
>              assign_kernel_eventfd(gp->type, guest_port, xc->fd);
>          }
> -        ret =3D be_port;
> -        break;
> +        return be_port;
>=20=20
>      default:
> -        ret =3D -EINVAL;
> -        break;
> +        return -EINVAL;
>      }
> -
> - out:
> -    qemu_mutex_unlock(&s->port_lock);
> -
> -    return ret;
>  }
>=20=20
>  int xen_be_evtchn_unbind(struct xenevtchn_handle *xc, evtchn_port_t port)
>  {
>      XenEvtchnState *s =3D xen_evtchn_singleton;
> -    int ret;
>=20=20
>      if (!s) {
>          return -ENOTSUP;
> @@ -2157,11 +2145,10 @@ int xen_be_evtchn_unbind(struct xenevtchn_handle =
*xc, evtchn_port_t port)
>          return -EFAULT;
>      }
>=20=20
> -    qemu_mutex_lock(&s->port_lock);
> +    QEMU_LOCK_GUARD(&s->port_lock);
>=20=20
>      if (port && port !=3D xc->be_port) {
> -        ret =3D -EINVAL;
> -        goto out;
> +        return -EINVAL;
>      }
>=20=20
>      if (xc->guest_port) {
> @@ -2181,10 +2168,7 @@ int xen_be_evtchn_unbind(struct xenevtchn_handle *=
xc, evtchn_port_t port)
>=20=20
>      s->be_handles[xc->be_port] =3D NULL;
>      xc->be_port =3D 0;
> -    ret =3D 0;
> - out:
> -    qemu_mutex_unlock(&s->port_lock);
> -    return ret;
> +    return 0;
>  }
>=20=20
>  int xen_be_evtchn_close(struct xenevtchn_handle *xc)

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro


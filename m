Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2567B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=UlOZUxVg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidez-0003eV-Eu; Tue, 29 Dec 2026 15:19:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xidex-0003dw-Ht
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:19:03 -0500
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xidev-0000wT-NQ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:19:03 -0500
DKIM2-Signature: i=1; m=1; t=1798575540; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:uPwTA+Hk3gzlG/Ee4iP/NtqmnD4+
 1xKFDAdiWNzUu4UEBAjgwFCFvY2ZHY/evdzG6xGMxIFdV+psPp6I59YXji4x45bwrg9f6Po2L3E
 kJclbiQucq1bMMmqHEJOt+VScE9uUPb6o123Jj110LHXL2KvaSMKwshyhrtt3T8B/qLcIeLLHHn
 BdihX+6g3OxbcgI+r3+UNaCHcxZbyWzA8suV49epXg8zdkvI1Lwp0lNyn4U79eyGGTGc9ozTkB+
 OFq9usk23osGbseYcG8lPirI8Av0sc8RMDGcqdtlo17yM+6JtfnyDYT4VWQ9aIYSqWk4NeiYGGU
 7SVY73b/pEhy4g==;
Message-Instance: m=1; h=sha256: IRQu0ISoSFWiFPw6UAREDMoaugr1nskcORBIsQLafSg=:
 g2kgqH77CsgIRU+tEWuA7vn/42NIIjSQKex4mvcmLyw=, sha512:
 MWp8m8JYx7RyKOOkbuJv4SJDZHgcNuXji94Vewo5xUnni4L1EqwqSEvVhQ4lLJ1PMm/jnFg+xPM3bxVOGMPy3w==:
 NWablalAdJuD9LaN9OFP90BnVRranNqpt47qbXugbXJpnATyj44k1qjWqmBt+xH+FQVvrtq/tFPq2X1FySnA8g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798575539; x=1799180339; i=deller@gmx.de;
 bh=YebZNuouBGLlc6R5EYtAWdq5oTZ6C7wzJ3Q8n0niivw=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=UlOZUxVgjvtA5LDUXz1J2liWFOCe/RMS42mcvrrCJfc+fJ89jFwih0FAdgLdepo1
 rxrFqZ1FDo6Uxw/UBy1kbQi0/af8YfmNeDC3n29Xz85DQABX4Z8M6x+eC5Y7oIiIZ
 3DTiABvUjJOVC1dFI3DJheXk9cXZuCj5bEVn1Ku8p0PVebo2ITyx8Wc3ej8mcFIJn
 ycq0B+MtFinUPJcs6LbnZv1SBsFV38vKf8tXiLB5rm6s7U2vF7DZeK9eybUMeK0I/
 r9ui5joH7SRrx+dyz73apI14/3ry0WPQyHYSGv7bWptVz1E+RRgLRHD+ghZItqObT
 vGMPqH4UA6TsLc3jrQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MiJVG-1yD0KK33hu-00mqbU; Tue, 29
 Dec 2026 21:18:58 +0100
Message-ID: <fdc708c8-6296-49e3-ada5-dbfd13d89d5c@gmx.de>
Date: Tue, 29 Dec 2026 21:18:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: Fix msgrcv() testcase on sparc
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261229194402.27959-1-deller@kernel.org>
 <a1bf0c9c-50d9-4ef8-897f-cdb9bedc0368@linaro.org>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <a1bf0c9c-50d9-4ef8-897f-cdb9bedc0368@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:F3V+mw1szSqZ1HYeCMo3aEevDnmQREjU2uNcTzZ45YtLNCe9drQ
 AFkjaeEQLgRFyh/FjcMzWL6pqOZ0deAypmAhV1kjJTNpS7bW01PZU2HReNcSd7HDGKfiFIw
 vNjE/wY+ZjWWEzOK/0Et/KhTEGAj/ZHR3huNwWiAYm54q7Grt/u4+iJ6yp7Bxq+p4LlCCSQ
 vbvrCml/E/rgvGjRxKzHg==
UI-OutboundReport: notjunk:1;M01:P0:ZhthdMgnRQM=;zCM4ZHGto0bPGc3gSbVal3G9ZLH
 JBQwvPCX+HET+fZiwCOTXQ+NekP73En28hjJ4RPnqUgsMHu9fNsYDNokmv/NB98ZMSboPbhT1
 qgsilVYZ1tvTOF+y7hkqO7zcLqijGQOOp4XPRCVM3Hri4uMRU4fRBtcMMQ4Gpatdey0oHmm7w
 f2oYf+rzozlwNMZ2p6AZzR/HBP7DAptEM8eeTvhXlik024nvHr0VGPT0hJaXIQv9zGY0i8khb
 NPVb78Qs4h8WNlKj+yxmg4h4YS09iqIiRBJs5J53JkZ1QYzMO64mtvHoD+8pw3sJiIgN0ImWh
 h6MqUHKChVugiqVlfsKOUOdkDc8e57LvfYZfJTN1DVIpPY1Yh5fGcW1L/pudE7kuiCSUGPnzH
 cc0n7oALy1g9S0DQzDOmf7hZ9bGjOAHJI7IGsfzrn77Lxl7Rg+QamRjAkcDd6rHgYQMenr3fg
 svQeFeKzJQPcIftoxd/upqNVn5uFFYUYPUyLJngmWPf64Y5PbeL+z/wrl3naHl9VdiH9FxTQG
 VJMGnQboSHccRfL9MSbAgZCy8d/+6tt3U9VgDbcwVid0emD35/V7YV4Q5rHWPJCDS6U4WmCzh
 ZQN3kb5KqPMm2woteTukgRQ2+ytQh88Vw9uYPBoHZH38pOs2vrULUXdpmX5iCJLXGATIkt0ID
 RJmJnrq4rC/LPK982D/Fd+ROQs52ebu5rpd4mwDr6v9Fxgkld8EYOOkD+bEMrY7thwPal7G8e
 Tmo3A0DPo+n6dY6sMAo0ddoHlRtf/g3f5aCcnb36sw9vTYHyMsLsg7JADaSW7SHpiSZLH2P+e
 gTLcLU8fmWbO8IY6ZqNDI1fuQqpELatSriNU6dqc2no6ZKb6x+C+412qIMSfNd2ds6cPXmaJ9
 /lbpdvx8zcuj8YrAGT4DofWDK5k84PmFBhzBLbR9300zdoMnmn5CoY0MoOYftnQaRl/VVeS/1
 G5Myr75BCYeejlGQUZa1N+6fwGqne9ngchBXDN4f1ySL2asHpDDp1ws2lecw8IAnRQpM3jeCq
 ye/bzXVpj3m11rG9v7KFLQ8xHcQKYg6UdYuctrvj7fMsIQYu15YIcP6iEQvSergOxWD1zHxfH
 m35fDkjBdr1LYBzBL3+4mZIR64K81hJXfeUQjkCr66kWZ32XThCbVhCeQ17xv7pnzjZBArd1t
 oBhKd02yf5LHDOoz0z+GzBMi9DKiSUs6aLwZ3jxoh+rd2yxivyIwHHdjvCJNT+yXF7QtUtHZv
 lWC/pjREjf7RZy3uDVbMp6Rj6fJVR5+jYiQRsuxXX7mf7N8/ZwotvkTJNC6plu+TO1jQkniQI
 2hO3DQII4fOnS3/kQeBcJIe4DNM6XFSLLbSfFcxYn52/smC+QZXXpoDXoqIxiVlSbfCeJybhr
 MNUph4eL43RnXZrp81DC5O8rGwRh6VWBEpRX78m7NcCJKFbeXL2lihOOD9kErZmBy1PfqDslY
 Rn+qfcnkFO+RVmj0Q4ucy5qpsYvXVKewn0eg4vJjTAYVtWxUNzyKg95eIIV1L5JSNwk+j0nfi
 aZxEQBkzc4cMWlgnDTbRufgj7n7T6yTE3dG4Eii1GR6AP2/jKNwEsyhlSyLYwcbBDP9PPxf/L
 yncbkOYl6gkfve+6uE11UNZ3yGvgriKA1Jg59XYfzr8XCYiRpqLeZzyLzdGm+CxTZXLVeOQk0
 iTl9oCF/6o0i7uzMrBP2JN7RATtOzu5+48A6om3tdAXpWFPHgNo2QoTXXRmqpiRICq43ac84R
 m+g7RSaCS67W+9uR10Y6ma+r3/WWqIs+f6xmQSEBEzRCFWdCz+t08GvSai4B8T5QeAUJ79/aK
 +CBUvEBTjSNcKia1vHwuX8Fn4a2nl+V7W/6FPJLgt3uksh9y/kGzjA0J880WDnfCrBzZXLLR+
 AmrCfqQ504+oa1+d6wHfiPZlJFgsShVh43tDUDa/mSEdvmtFcgn/EdWbojCYUiGH1pSFxRbQI
 +C1hzOCdVj2MfRfZ/MiWML7JVymM7tZqgYkul3ENGWTWJ7R4EAMhRWNkXKI5WRX+KEiPgXd8E
 GORO+Mc4B0XQDkj22e0GhaxPTqqd2UozP4b3HYRvZV9y1fhUNFwqnd9MAsH1JmO5fhfY3dNF8
 J4TnOmMDi2MYjkeM+WIO6/aXIfQoTrd9fsMzlrhEu8/odI9KFyQHqd4MgbeKnGyR2UCHoisWa
 WNTNuoZSaLSpg6S4JdXSvgYLHQnzhvBLnP32gXzmI80r3ec+hfqiJw+aIUcf4Xl043hcZrbsK
 dpbaZKg2t90pwy0YilILMRct3MTQBDWJDCzWjJzuAsW2bw0KtDiA4uFeebEkqs8beH+ZmLinD
 Usy+Hq0i+RTRy8VVNy3uwmyrm5uMHjaZxvgJ04UQ8OC0VXfsPlUP8zKieqzUDijNUBYYD/7S6
 U+Ty+qjdAiGTPrfBxAdOSPlxWh6B9tjhLR8MCy0ybOrpCIrVLmUkGa2KQawnMnehkhYwp5ezl
 RP2v1q0ULvJxWBFjteXdgsszvFCNCotlcZAZu7IWNDVpjej0t1hwrlHsmPhZmZUapSXfFxmFL
 ydE3R3zABmLqaNHoUThmcAxIzGLWIk9WzF3QFf06uN79uI6OJ35r6RtVNHZQC7/GhQaUej647
 9xLTogjR1yR7559WGx7WHY7r/kEsRVZdNbpivkZ0tKotiLXWktNe9ksUCSZCztmxAcX37cQka
 iELpApbQG/FWzl2OJwKzxfSLc80NA+EdgrpBHzYKywlCQWztu/y7IargPAH1fgUEMH2Hge3SE
 1Y4AdwdpPW0FD2K2LT1waIMp8nWbmiUrREyi8k9/CjsJ1p8o2ukB3nWN4jSz0CvT3MFhLrXCY
 +ALq5dtR1EsWwS0XSYZDQcZKIjL2KBdGIEthZfyP8xmxFHSzxhbcjRpylRgv1QjT5F2Qhuv8j
 0E5EL/LRFI7N9kdvdHADBWG8k3HuJFi8Qmd4Iews5sWTJEw4kkd2XCuSYDsZXgODTV1CcAZ5c
 XmH7Z1kgtx6HI7AMhema/XFc6pnSnj7+dci02Jon9lsbw3PwfO5W9c4hqtWeyRuOJUI7Nwiej
 zv2AtSpK2Klqr+Lkm/tQe4dHufYS0IGzzo4Qg5sqipTcOTwIFCJGeTfcWnjMGCB7jCCEvectV
 xdrefasyYXiSXxXMoOeh1Xzo5rsmENlXEDPRZMIu9JNx6nGcoX+uOlZr1sj9hUr5345JvUtWs
 /3B4m+36Hf/4HPfQGiIzVpEgF+SQu5+qpfyrZZRl9ZXvU9N1+qT0FfHfMQrkuHvOpoVLlrb0J
 6Jd0Ae9ThiD3+xmB/f19Z50Ck2FTf+HuSl0iNkfBz+LoXIoLTUb41QNChxbaZNsjflVEXKJrv
 ag/OEWbeH9Mn/sfN+G0xLtCTWCqVJuZOHJAeCsjG3vgMs89DsWzozs7ZwdUIE98nyJyvy1W2R
 hB6LKllzSnfiy1i4s934Pshq7PbSpr/3A4pKXDW3MGw8d8q8r0WRz+QUthcvilWzbAsFF7esn
 HnAjN4Z/QCUN5P9lxkIQan5MFfrvFUS5Zp/MR9vuGct4Sch0TuphnFEbHBSiyufw9qRvUJtIt
 vskehZubmA/wl7Ry2yop+NbFnC7Ze2MNS61WB3iJdcNEp0Y6yafU2+CsCTkSgtg90K5F+kuHp
 qbHEx5z2heZMZ4cpf+VmxAyHzyNhJAauM7/k6Y4G/5dQp2s7XDo6379RUFYzwhVfWd+R8P09t
 z8rfgGRIrPmUMPL5u4t/CeRGi/rujPbD89//NJ7ceoMqoLAImlUcWxZIAd58Lm1GA0v+pFhEG
 vDJneZf49wPoKuZAYT8vuobokRwddr8NzCPYQEkI+mGBEVq2VE6wq0Zn+bS2ZOMXfk0sVCuyP
 kEBlmC/YJXwg9X0sfKdXjlKZrZYEwcm3tPUnK9Ix6Utfh7l23sPacQLMfb4UbjuH5Jkw/RDJV
 lH+82p/R+ALLU80+GOrO4L3DDbcNSwwAAgqX0SFUSFFK87etiqvTv2y9gq2MrELidoZXjPgfI
 my66flxLzMmVSmOC1AUX1IU6gDbdJkRt7pbgsbQgLtc07IDbE9YEEdiKVzc3FIjkaMzqx0Aqg
 980og30ywoYSiWktl61agWdgseFKeHOw1KsWD2Ue4dCYyCsMoaUMm8FmstZGV+5A9k6DMFc3U
 DByGpzt+lmei0CnOFDbhPllsflsEFVW7YLAvdE+SHoEpaaugBjM2PumeVkYdU/lPYdufUT2lK
 AizORn0N8KGZxXuIzTMqpJOiPE6RcmCfQ0+pPlw9r8drghDveHM0mfFnkVhAmlANAYXlYzlkJ
 tWIWNXNqYGoq7FNS71+9eiv/SpffufaJygacZnS3zc3weSl3rGPk6S8kyNknc1cmR0ve+U0eu
 +spQ+CcsGeBlzJwLzmt20cK0Dk8FSHRovy6FPPdZfM0npeiEe+kXTBSyLimNySADfp5/8qP6f
 aoF+rR9HOkJRA1bv3SARsuF7sdZ1WKE+IzzRsiiHYFRqUBhtIhiptR58V2L3aMbi9T7HrJjX0
 dNzdNDwPJGyYbtG2CwVleTRsYAgOQA4laLm4MAFCfy3j8d7G9elFxqLKB0JkVmXI91L7hAdoa
 u9wvURkUnmprNpC4jGj4jg7aojDl49W4DUBdGEQMLbTZaA1DjlWUdtL4Bau9nK/i3MImsfqtU
 i2syK8EHX5CjXJzV8+zR1UIT7oXrUmlBCeJTJuyjrbMywv/mWZMvJTrLV4ISbicgVKVjt4Anj
 KLFAatm7PCxgygtgUjS+L2s0Wrjk8tWAt1p0dyUxORSjaihXmAsUyuj1o8IMgz2F5nZjSLxgR
 trMDRtGSVirru+QtRyznrVYVkLtpz0qQd3XPXi36b9xRz5kdQzlEeASm7bOTpddp6+L6E9YZv
 jt9E2dCIGYxaJnqmrxiJ6wIc1ERU5YPn9Iv+hXb4oVcI4dduLKXZ3gyhsKnOOwkjglKyUgJbP
 qdBpOyQy/NlCz9l7oRajo958PvSJNVBqcFNvhILJLJ4M0MXiPnkTCOzkaB5Fms410TY1b3n4h
 fQEdWcRTAd88E/peHYHQsakw+XKkrc23GlKnwaI9vOBQ6nDq9qcjvipbQpHnUMJKBJ2Uhxws9
 1f9yf08qh5oHaLkDOfCOJ1/EMq9U4B9zl2M8BgBt+XkzrZr/BcvGUXmmd8L5bd1BSc+lFc4nL
 MvNmYhL3Nh5EbaaNZK8UFs4pHWuQs+20Aw94mQ6ZMHIlALDhSMebhopRxGTXAY7I1BDsIx5B8
 zxHv8XEWbGcibH4XvhF8pbOAaD30JmADn7c1lCl6DQomxFRHR+K5AIeejG7+n1RCfvBPK8mu7
 WnDxeUJfiPWjPaXceCLXails5VPa4D2jgyq7CGH/+ptFcab6TpgvsuTYQWWUNbN58W0oTkmdU
 HNiIYzBezpcr9XhC7zctwlxa258OU7xxpHqH7Dcj+1E7juqFY+rkOixogOSADTCf4Bxd2pZ+7
 tQI7NWbv7KKHtLEQPcExAlOx1/1sAtBaSky2CmNPNBnII3vj1/xbU29+cGZ0HpGEYleUi2oP2
 yN44iq/53zN53/WlSK4i6Ssd0yGp/K0IDx5Duq1bQ25S7cIbw3lkfGiiwTinU7iqH+li+6uMK
 z9VGTezAtuF7aH3a+Oqa/JVeL8DO+BB0HA1hJBJWtSg5CbhIbbuHt4Iodj5K/aN484g2koMPr
 lSBQfs8nOhuiHEg/1rRezlhU2G4qKeNYHLhHig4U8EYhrRYy1O6LUJwuu6JfZwsrdnTx/1JXI
 6AZ34CznRqfKPbhbuD/7V3WkajZ9KwAf5cCznlqhfFz9qMF1D1a3W9IQuVxCaBqSenWxqgT8J
 dEaNP9VmppjJ4fS4Y7PoS/ItDERE8ey7XeucwOVrPL8ij2CoWkh07PAfLtI+Tvp4xjAa7apRP
 Th3DKjO5r3K/ELzw3RiVKWtCgN0FjjTirv2ARBtTAFY9v4WYArRgbWQl9GXjJq3g2ElAhYgrM
 cWR/HxbuwF416esN9rl2DcsJy/3B3+H6rbWXx3Z+wyMerAByRd7hG1r2npxE4XJMjSH2iX9jU
 FDvYpdgFoC94ncgdRMAAsnRUoU8UeoZMYiVPm+ghrNFlyugOkJbcgCAiukc86W0yYzyIqcCzw
 /ZJjx4AMpNeW+tKdkZ1DcHgLtEYe2t47MJ45v6pAnxzrlIbg8kbcZe7eNvCRBhwWolShets5u
 pNf0dmWazRNF+er3oQSEf/2VYMg38XvAAAEsNiPTLSnV5ZNqRwgRwkgVAQ4EkN3TxuXjEHzf5
 f+9gb+mcdr4LTmrSXFGu03530HbmK0qO4nxH+2BqRJhgi938v+ul8eKMILlDdzVx1VprUIZcO
 56I38kiWS1emW/a8hLm6jSvMzXZZb2LWHrJT0wQBR4uuZFh78gYXtjJMrazAeFgDXZpRL4+9s
 dwyOK37MLNTAWCHFWZxg+4MfiaZPOpLvHUptGP8PcDuZneT3LsEuIDzDYzI6ckUIofuZ7oVVs
 PGEaksqxgY1iqSKgs2G4kQPUbP1tDwz5VQPYaVmscs77MYIVgAvNYdX7gwHIuAhEnZGXlgbZJ
 n9MvEpGfyUzEsfV+7TbmQOq0c6A34NFNOySfvZod8e2uWBXMxnlVrIWJBHoy7HXoILDi+q+P1
 fyuQTCnNRFukOcyLUdxPYWRuPfQeyS5Iyse8zZDl9YtsDWoTT9tlr7FmMrN5XOw7RuPml3mdI
 i+/ZnEb0UNkCnp9ruwdR3ejk3x8ahVJsSXYpHi9cIFlVSPQ/73LXNWs8VhdE9CR39PiVnofYm
 n69x4+hNxcqCY5cfIcQ+9azVgYp2E8psttoLcwcC5icJLTjH+0dOfaaIK+yNy328yS99CY2od
 MJXJgFXy4FEIJPLaUoswSBrYvr2105QWXvEtLqghsIwaRq+68F3IrPBuntv8tVRg/svTu7qT2
 Oc8h+eLzliHVcR0tqZs1cqJh8WrgL3cxkGDtF2hUC/VuOacn/Q+3YTgaueQ4KrXurMqP8tbKA
 ld/42MQcICcAdyxBMH4eTE7DjtxBauo1+OKUzYckvjhCFy8ETFYTvNwgiz2RJMK4sIhLbZQuI
 AWSix1NcpXsyPv4hQOxC9NXlS1y7MnEYkOrLoqeU01wU1i9oPZGUBgKnbCqFHnZuNqtaYQ1Y5
 In+cDlR6p4XccfsRDJmQG80SnDa3fpOoRWjzesWIAkSkotGyUYlzjG5Qpp97nBZNzhHxSOeL2
 UrcBLnqtZAPvfejRU2UKY=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 21:01, Richard Henderson wrote:
> On 12/30/26 06:44, Helge Deller wrote:
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 ret =3D do_msgrcv(first, (unsigned long)tmp, (size_t=
)second, fifth, (int)third);
>=20
> None of those casts are required.
>=20
> They should have been abi_*, but that's taken care of by the use of the =
proper types in the function parameters.

Thanks for the review!

I've now changed it to:
ret =3D do_msgrcv(first, (uintptr_t) tmp, second, fifth, third);

since, without any casts:
 =20
libqemu-sparc-linux-user.a.p/linux-user_syscall.c.o -c ../../home/cvs/qemu=
/qemu/linux-user/syscall.c
qemu/linux-user/syscall.c:4681:40: error: passing argument 2 of =E2=80=98d=
o_msgrcv=E2=80=99 makes integer from pointer without a cast [-Wint-convers=
ion]
  4681 |                 ret =3D do_msgrcv(first, tmp, second, fifth, thir=
d);
       |                                        ^~~
       |                                        |
       |                                        struct target_ipc_kludge *
qemu/linux-user/syscall.c:4426:54: note: expected =E2=80=98abi_long=E2=80=
=99 {aka =E2=80=98int=E2=80=99} but argument is of type =E2=80=98struct ta=
rget_ipc_kludge *=E2=80=99
  4426 | static inline abi_long do_msgrcv(int msqid, abi_long msgp,
       |                                             ~~~~~~~~~^~~~
[44/64] Linking target qemu-arm


and when using (abi_long):

  4681 |                 ret =3D do_msgrcv(first, (abi_long) tmp, second, =
fifth, third);
qemu/qemu/linux-user/syscall.c:4681:40: error: cast from pointer to intege=
r of different size [-Werror=3Dpointer-to-int-cast]


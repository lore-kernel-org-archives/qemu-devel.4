Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02B3606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvFaknoQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+ug4wrg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRwd-00019m-Rj; Wed, 23 Dec 2026 14:24:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRwa-00018f-Td
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:24:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRwY-0007HI-JZ
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:24:12 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNJLUfp2355972
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:24:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /pRDelW4CRbmjt0GVDYWtwQhYZpyI5LRiVmCOal8Ly8=; b=UvFaknoQ1070NHNS
 k0+628DzQORKBFTtdQOs0myZHz5oYl7MXKBQEht2stE96vOT4963omBdHzKd2o5X
 WYLQsUGJoFPcuOnmRMIp4mBouGoGzgx6TFH4+oT5AJC2jPtA5RUfkUo87/U3f8A+
 Kf/w+ciJRSDROU3tdIw5so7Y8mr+u22OQ36zUI36egIotNudKXeTqyrRMje+sgwE
 dUpYOnCRT4QzNVYlN2tobRG368ZQCoLFGO72wFwW6CWhD0P+cZ9kCUTc93i4C727
 SSQgSdm1Bl1nAMJRBFQAFqARZ2Z4BYXWOv51vM9ZhgpUN+ojIaAjiw4aoWDMi5KB
 mXArZw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcehy5e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:24:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94d50bd21f9so393677585a.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 11:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798053847; x=1798658647; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/pRDelW4CRbmjt0GVDYWtwQhYZpyI5LRiVmCOal8Ly8=;
 b=T+ug4wrgbrnhI2/UHk2ShuLep/VpOwfv1N+1uf2e8md6dW3+pxhD9oSXCmujRfoLDk
 4vlmV7Cymo4abkphjlPDOr46ogAhXMbKDeG5pHU5gwN8TQF/Fe+hN6SP/whU0MaxQgyl
 XkOHwWAi/gpCLst2F8Ur3Tsq8l/fyA4T4JWBMOlHtVbxUpJz6OQQsDZwaZfJD92AF4kX
 kh2oJVcNMBf33LrrBTdny1qCuJHA+k+je0anZH9UL/znQI2uNeb1gCgSg6GVMu8n2qBG
 Y08q8Ss1odEzeorpheaepTwLVdhP2+1hshMbulUT8/V0ye/EyeKOS1AxnI9u5mOvEw69
 vUnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798053847; x=1798658647;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/pRDelW4CRbmjt0GVDYWtwQhYZpyI5LRiVmCOal8Ly8=;
 b=fuVXwXPJEqNYW7FLvWygZg+m3JDLp6mNAf/mEB6rjIDgwCDYfMo/PHqCzTvFkyiJ8g
 5n1/PO4RP3l+TjV3HDtffu0dmX9Dqyk23TETqKgD3yBaHyXq5CHtRS+UC4lUYLVBnByn
 qVdKUJRcpx75L3pLbyETJLgAjw9+QiBpuDw+6CiP91MInYGWRpMj4HxV22mAhPB9s9Uh
 sZmPE0S3IvGcYoRiO8eQn9ebnzB76Hz1LbahE/j3385Z1rA6fzQ2s4EM2zYj17II5Cwd
 zjEmySEveB0xxy6iONd2qGJmRFvrUhAfcKjdpwbKOT/27hCuiVPGxAsS8kOycdvzx2Kg
 c9ew==
X-Forwarded-Encrypted: i=1;
 AL+hErEBOQyqXE58CPzFdt0vU31MprUC1cGriVeOZp/yERHZ4h7ANATk9YfxilA/+TG+SIeSLRbVJ8Y7Jq+q@nongnu.org
X-Gm-Message-State: AB4q+uHSc5uDONUk6Hq/vaUcNYLZ2PWMehvRwG2uaK9J81njEMXljU8/
 CqQDTGa2dM28u8u0ti637OT+sCiGd418OR48vW9BECoSKsZRop8N7NUCFtwV3kvNEA03Y+N2N7d
 ODpZY6rMwvFWJW2ViF2BS0j2NtaSWd1T/UT+JTEzwoXidG/xxDhV6rRBMpA==
X-Gm-Gg: AZFdTZctV1ufOg/zbDzlCNg4mKVhaXgjVWJke5AOJeMNjSTJ3vGUeRmxDybD5TGFEUP
 llvqK22kdF5Dqjyk6szrrXHh0eHnFJ7pMeewFbmM2QyT9u3LRP61drY0J7ywgB8qSALpTzOjH5Z
 ZnfPwJpm5Riywjd17YDazyHFwNPnpRCn5NdPiHSyt16PO64Kd+VuKTszuydpdb8JI/FseRWym03
 mnk5nQg1cMU1Vsj0dhIWqBYUsEI+yiF1RArV6uXHMTnHri0deX/Nsmx3UBzZRRgvpn5vb+GwTuZ
 BV+it1h4exfw9Ma8UX8CfRZijzYIN/iW/feBgPN6yM4qb3+MXET4gbqs9LZzISALKP4Zbo8TpMH
 wnDHsn+9YUpJEZS5JLfcDutuCLSQ5dEM/Or07QP0axBCO7m/0n7GEzUg69gziYyhWvq74D+0jrv
 hbpFa068nmBBU3g5+SAfqk
X-Received: by 2002:a05:620a:458a:b0:93f:365b:42bc with SMTP id
 af79cd13be357-9562cab31f4mr1235714985a.52.1798053846797; 
 Wed, 23 Dec 2026 11:24:06 -0800 (PST)
X-Received: by 2002:a05:620a:458a:b0:93f:365b:42bc with SMTP id
 af79cd13be357-9562cab31f4mr1235710185a.52.1798053846371; 
 Wed, 23 Dec 2026 11:24:06 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9545394e5dfsm786793485a.4.2026.12.23.11.24.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 11:24:05 -0800 (PST)
Message-ID: <649ef292-9329-4949-adbb-17d21a02b279@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:24:02 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 01/10] build: add optional librpmi dependency
To: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261113075906.715870-1-subrahmanya.lingappa@oss.qualcomm.com>
 <20261113075906.715870-2-subrahmanya.lingappa@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261113075906.715870-2-subrahmanya.lingappa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c1fd7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=3yp_5469V8FB8oCgZdAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 0RZuBMvOYEBA0t9YfhrO6GcV59kAdBeN
X-Proofpoint-GUID: 0RZuBMvOYEBA0t9YfhrO6GcV59kAdBeN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX5u/Wds2WyEfK
 H71hsSwzJDxWFYeJuG01IDkm55lVpVj5C8IS021+bB2Ioe8hm8yO7brpLfJTShONNc/JlbNovIj
 hWKMetabOfz1OS1++cdI/h3D/4ngJ+8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX0XEuid1d+HLq
 Huj+N3JsQsL7WD9TQIvbiJHB1Uqbcm8qNljAK8JQ2pEBy50NNpcYzyKI34qGk0PyjXK7ln7NeWO
 mf/MfsUmtuEG5IcizxXDWuaDTS8STdlDoNEQMu7dnCRdNh9enu4bbKlobOTl13P3Ua6D+2kngrB
 k8ynx9ZGaoDcDziu9Ca5lSRDesXX2MNBYW9O1X0GAUYqYUCwVFNmF56tjJlVJV2tPHbIhDSAwPo
 nZsuhK5Q+SXcU83eHdMrW1Qyjk1y+6V56Q16aPS96Kq7KMj4bME50XKXmTwKMnc6pznDzyNv27l
 Xvy5QnR1rFaAIjeSJAbNvQhEgs5PnxT1+uI0t+wVbl7gOR75jnAiACulurRqrGtGpqqbDJNNxHd
 8/Gflj14L4S4Wn7TIhWdYwLT2eDh6Lg9BCs0k9pL1kujlGiIcGuaEVi+yAhkiQFRkJqKroiBuAw
 U1NLoGIMnrKC/HQOXxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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



On 11/13/2026 4:58 AM, Subrahmanya Lingappa wrote:
> Add a meson option and config probe for librpmi so RISC-V machines can
> opt into RPMI support when the library is available. Keep the dependency
> optional so default builds without librpmi continue to work.
> 
> Require the System Suspend constructor used by this series. If a found
> library lacks it, warn and disable RPMI in auto mode; explicit enablement
> still fails with the unsupported-library diagnostic.
> 
> Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   Kconfig.host                  |  3 +++
>   meson.build                   | 19 +++++++++++++++++++
>   meson_options.txt             |  2 ++
>   scripts/meson-buildoptions.sh |  3 +++
>   4 files changed, 27 insertions(+)
> 
> diff --git a/Kconfig.host b/Kconfig.host
> index 933425c74b..6f98dadb2e 100644
> --- a/Kconfig.host
> +++ b/Kconfig.host
> @@ -8,6 +8,9 @@ config LINUX
>   config LIBCBOR
>       bool
>   
> +config LIBRPMI
> +    bool
> +
>   config GNUTLS
>       bool
>   
> diff --git a/meson.build b/meson.build
> index 71f135f053..3dd63772e7 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -2026,6 +2026,22 @@ if lzo.found() and not cc.links('''
>     endif
>   endif
>   
> +librpmi = not_found
> +if not get_option('librpmi').auto() or have_system
> +  librpmi = dependency('librpmi', required: get_option('librpmi'),
> +                       method: 'pkg-config')
> +  if librpmi.found() and not cc.has_header_symbol('librpmi.h',
> +                                                  'rpmi_service_group_syssusp_create',
> +                                                  dependencies: librpmi)
> +    librpmi = not_found
> +    if get_option('librpmi').enabled()
> +      error('librpmi support requires the RPMI system suspend service group API')
> +    else
> +      warning('librpmi lacks the system suspend service group API, disabling')
> +    endif
> +  endif
> +endif
> +
>   numa = not_found
>   if not get_option('numa').auto() or have_system or have_tools
>     numa = cc.find_library('numa', has_headers: ['numa.h'],
> @@ -2449,6 +2465,7 @@ config_host_data.set('CONFIG_LINUX', host_os == 'linux')
>   config_host_data.set('CONFIG_POSIX', host_os != 'windows')
>   config_host_data.set('CONFIG_WIN32', host_os == 'windows')
>   config_host_data.set('CONFIG_LZO', lzo.found())
> +config_host_data.set('CONFIG_LIBRPMI', librpmi.found())
>   config_host_data.set('CONFIG_MPATH', mpathpersist.found())
>   config_host_data.set('CONFIG_BLKIO', blkio.found())
>   if blkio.found()
> @@ -3286,6 +3303,7 @@ host_kconfig = \
>     (multiprocess_allowed ? ['CONFIG_MULTIPROCESS_ALLOWED=y'] : []) + \
>     (vfio_user_server_allowed ? ['CONFIG_VFIO_USER_SERVER_ALLOWED=y'] : []) + \
>     (hv_balloon ? ['CONFIG_HV_BALLOON_POSSIBLE=y'] : []) + \
> +  (librpmi.found() ? ['CONFIG_LIBRPMI=y'] : []) + \
>     (have_rust ? ['CONFIG_HAVE_RUST=y'] : [])
>   
>   ignored = [ 'TARGET_XML_FILES', 'TARGET_ABI_DIR' ]
> @@ -5036,6 +5054,7 @@ summary_info += {'TPM support':       have_tpm}
>   summary_info += {'IGVM support':      igvm}
>   summary_info += {'libssh support':    libssh}
>   summary_info += {'lzo support':       lzo}
> +summary_info += {'RPMI support':      librpmi}
>   summary_info += {'snappy support':    snappy}
>   summary_info += {'bzip2 support':     libbzip2}
>   summary_info += {'lzfse support':     liblzfse}
> diff --git a/meson_options.txt b/meson_options.txt
> index 9ae8e44ab5..62c9eaa20b 100644
> --- a/meson_options.txt
> +++ b/meson_options.txt
> @@ -208,6 +208,8 @@ option('lzfse', type : 'feature', value : 'auto',
>          description: 'lzfse support for DMG images')
>   option('lzo', type : 'feature', value : 'auto',
>          description: 'lzo compression support')
> +option('librpmi', type : 'feature', value : 'auto',
> +       description: 'RPMI support')
>   option('pvg', type: 'feature', value: 'auto',
>          description: 'macOS paravirtualized graphics support')
>   option('rbd', type : 'feature', value : 'auto',
> diff --git a/scripts/meson-buildoptions.sh b/scripts/meson-buildoptions.sh
> index 0f8b56bd7f..1c2ad8f0f4 100644
> --- a/scripts/meson-buildoptions.sh
> +++ b/scripts/meson-buildoptions.sh
> @@ -147,6 +147,7 @@ meson_options_help() {
>     printf "%s\n" '  libkeyutils     Linux keyutils support'
>     printf "%s\n" '  libnfs          libnfs block device driver'
>     printf "%s\n" '  libpmem         libpmem support'
> +  printf "%s\n" '  librpmi         RPMI support'
>     printf "%s\n" '  libssh          ssh block device support'
>     printf "%s\n" '  libudev         Use libudev to enumerate host devices'
>     printf "%s\n" '  libusb          libusb support for USB passthrough'
> @@ -390,6 +391,8 @@ _meson_option_parse() {
>       --disable-libnfs) printf "%s" -Dlibnfs=disabled ;;
>       --enable-libpmem) printf "%s" -Dlibpmem=enabled ;;
>       --disable-libpmem) printf "%s" -Dlibpmem=disabled ;;
> +    --enable-librpmi) printf "%s" -Dlibrpmi=enabled ;;
> +    --disable-librpmi) printf "%s" -Dlibrpmi=disabled ;;
>       --enable-libssh) printf "%s" -Dlibssh=enabled ;;
>       --disable-libssh) printf "%s" -Dlibssh=disabled ;;
>       --enable-libudev) printf "%s" -Dlibudev=enabled ;;
> 



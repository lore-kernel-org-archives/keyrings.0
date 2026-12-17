Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528560;
	b=y3MfpS6HwWaYAAPd3N4daxDgOtgDYT0UuFqp/tTsCylf9lRC56JClH9PjbTotthQ90aF
	 u4k7BQ1CGU37j27Nr40HTTmdFOLptO48zxwDyQ5lPGg7mw1z7LH20Lli+a9FfglgTYR1M
	 NCF9lva1v4yw1coJsMuWURCyshYs5ikCZlgfDag7yMW6jOEy7fnCnF/owGMd2HGvYti2c
	 M5H83X4WotTX/5lcREKp74h0aGF7qoAhQBLp24pTv1xQ3+4xgroA/8ZUqQqNMjB4rcZFO
	 qUP6qv3OkEo/QhQTPCk89HAFmBj3/CmrjGG33ilAxWVsfzHfCho50ndzUi1kz4KdNfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IiYjRFvFp3shsI1dukcyJ1EDOW+OW3FfD+BsRifxTXo=;
	b=veAEoNZuNAlpQ/TMyhsNIXpHYf0YIYO44uK3a4bIF015FSFMbhzgJWlK8Yb0u4k4v1hl
	 kIXhUpG7Y/YD1u4VJErJbnBNfYQdFcU8UZIeGaSjdigsphNRs7CkneiB4myZD8f2V3Uxy
	 l/cyGaBJwqn+wnRsQFFasZ9WtBygPWPVg3JsO1NwHCsn+KLVW7xmyBOSifxM7cmnxQQ5S
	 kC2E66ZwyFlUMlD2ZIbxtNeckCTgIeSjCi9VplsnPLvQEKeNtMSGjwy0zkS9gNFqEd/5a
	 Oz4zc3fvO1A/TUJaCwCBpQ+i71XAoSttxcxQB00u+PgUxz/p+9lysQugYO1i9PjLx8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfya2xk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6861D606A323
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 17:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vfya2xk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C0B1F000D9;
	Thu, 17 Dec 2026 17:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528560;
	bh=IiYjRFvFp3shsI1dukcyJ1EDOW+OW3FfD+BsRifxTXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vfya2xk8uQ+hgv1NH7cM2OJw1KKYIJX4EpoxaWs99QcnJQoftzhyTHNo2ow8ALtq+
	 1NenJUYCJQiJMD2bzv9jt2404ivvPepVHPjsbjmRylz9kKR+guWgy3rlfzc5PJbbEi
	 f4fOddQYqmB3UrmT/1ZvAaPdOmDSfV0oJf9+7ePVIn1zS5odXucB81rwuvF9dPSp3j
	 qnrweLojvLv77XepXj2K9cDv54F7rfi2x5Q4F+1x7PduxXTX5QFMG2G6DpR1JwDqJN
	 rMS4ROV1HFvJcjKJ18PzFt2qMnvna30afYzz7EkZSOT48jwzIwGsuiOBDMsVygqTJ/
	 cGEomZ7VNSL0w==
Message-ID: <sashiko-outbox-275769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests: tpm2: fix wrong output directory
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Bottomley" <James.Bottomley@HansenPartnership.com>, keyrings@vger.kernel.org
Cc: "Jarkko Sakkinen" <jarkko@kernel.org>
In-Reply-To: <19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>
References: <19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:29:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: tpm2: SpaceTest/AsyncTest setUp() fail when OUTPUT
  unset or empty
- [Low] selftests: tpm2: Fixes trailer cites wrong commit 721cb3c8bc88
--

commit e2139c19bddeac893da3c9c0c8d9fcce0cce6bba
Author: James Bottomley <James.Bottomley@HansenPartnership.com>

> selftests: tpm2: fix wrong output directory
>
> The current tests don't respect the make O=3D<dir> parameter for their
> output logs.  This causes a failure if you're trying to run them from a
> read only source directory with a writeable build directory because the
> tests fail with a python error trying to open the log file for writing.
> Fix this by putting the logs in the correct output directory.
>
> Fixes: 721cb3c8bc88 ("selftests: tpm2: install python files")
> Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  721cb3c8bc88 ("selftests:
tpm2: install python files") only updated Makefile to install the python
files.  The relative log filenames in SpaceTest.setUp() and
AsyncTest.setUp() were introduced by:

  Fixes: 6ea3dfe1e073 ("selftests: add TPM 2.0 tests")
  Fixes: 8f84bddcfac9 ("tpm: selftest: add test covering async mode")

> diff --git a/tools/testing/selftests/tpm2/tpm2_tests.py b/tools/testing/s=
elftests/tpm2/tpm2_tests.py
> index 6fe60e00ff065..fd61c10b864ae 100644
> --- a/tools/testing/selftests/tpm2/tpm2_tests.py
> +++ b/tools/testing/selftests/tpm2/tpm2_tests.py
> @@ -238,7 +238,7 @@ class SmokeTest(unittest.TestCase):
> =20
>  class SpaceTest(unittest.TestCase):
>      def setUp(self):
> -        logging.basicConfig(filename=3D'SpaceTest.log', level=3Dlogging.=
DEBUG)
> +        logging.basicConfig(filename=3Df"{os.environ['OUTPUT']}/SpaceTes=
t.log", level=3Dlogging.DEBUG)
> =20
>      def test_make_two_spaces(self):
>          log =3D logging.getLogger(__name__)
> @@ -306,7 +306,7 @@ class SpaceTest(unittest.TestCase):
> =20
>  class AsyncTest(unittest.TestCase):
>      def setUp(self):
> -        logging.basicConfig(filename=3D'AsyncTest.log', level=3Dlogging.=
DEBUG)
> +        logging.basicConfig(filename=3Df"{os.environ['OUTPUT']}/AsyncTes=
t.log", level=3Dlogging.DEBUG)
> =20
>      def test_async(self):
>          log =3D logging.getLogger(__name__)

[Severity: Medium]
Can indexing os.environ['OUTPUT'] directly in SpaceTest.setUp() and
AsyncTest.setUp() raise a KeyError when OUTPUT is unset?

Installed selftests run via run_kselftest.sh do not export OUTPUT into the
test environment, so both test suites fail immediately before any test
runs.

If OUTPUT is exported as an empty string, the f-string also resolves to
/SpaceTest.log and /AsyncTest.log, attempting to write to the root
directory.

Using os.path.join(os.environ.get('OUTPUT') or '.', 'SpaceTest.log') (and
the same for AsyncTest.log) would preserve the O=3D<dir> fix while falling
back to the current directory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/19188b11e2eb233e1c8=
2ffc257677492403c1ff1.camel@HansenPartnership.com?part=3D1
